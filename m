From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hadoop: package rewrite and module improvements
Date: Mon, 25 Oct 2021 05:28:42 +0000
Message-ID: <141143.rc735266404@nixpkgs.nixlore.dev>
In-Reply-To: <141143.rc735250919@nixpkgs.nixlore.dev>
References: <141143@nixpkgs.nixlore.dev> <141143.rc735250919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141143#discussion_r735266404
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,180 +1,96 @@
> [...]
> +        mkdir -p $out/{lib/${untarDir}/conf,bin,lib}
> +        mv * $out/lib/${untarDir}
>  
> -        installPhase = ''
> -          mkdir -p $out/share/doc/hadoop
> -          cp -dpR * $out/
> -          mv $out/*.txt $out/share/doc/hadoop/
> +        for n in $(find $out/lib/${untarDir}/bin -type f ! -name "*.*"); do

Are you sure it returns directories? `-type f` ensures find only returns files. As for readability, maybe it's just a matter of familiarity, but I find find's syntax of "find in this path all files that don't match the name pattern `*.*`" more readable. 
```
[illustris@illustris-thinkpad:/dev/shm]$ perf stat bash -c 'for n in $(find ./bin -type f ! -name "*.*"); do echo $n; done'
./bin/mapred
./bin/yarn
./bin/test-container-executor
./bin/container-executor
./bin/hadoop
./bin/oom-listener
./bin/hdfs

 Performance counter stats for 'bash -c for n in $(find ./bin -type f ! -name "*.*"); do echo $n; done':

              5.25 msec task-clock:u              #    0.899 CPUs utilized
                 0      context-switches:u        #    0.000 K/sec
                 0      cpu-migrations:u          #    0.000 K/sec
               447      page-faults:u             #    0.085 M/sec
         9,854,259      cycles:u                  #    1.878 GHz
        15,911,728      instructions:u            #    1.61  insn per cycle
         3,607,606      branches:u                #  687.434 M/sec
           103,533      branch-misses:u           #    2.87% of all branches

       0.005837019 seconds time elapsed

       0.004626000 seconds user
       0.001255000 seconds sys
```

The glob on the other hand returns a single line containing paths of all files. This will then need to be split and tested to see if it's a file or a directory.

```
[illustris@illustris-thinkpad:/dev/shm]$ perf stat bash -c 'shopt -s extglob; for n in bin/!\(*.*\); do echo $n; done | tr " " "\n" | while read line; do [ -d $line ] || echo $line; done'
bin/container-executor
bin/hadoop
bin/hdfs
bin/mapred
bin/oom-listener
bin/test-container-executor
bin/yarn

 Performance counter stats for 'bash -c shopt -s extglob; for n in bin/!\(*.*\); do echo $n; done | tr " " "\n" | while read line; do [ -d $line ] || echo $line; done':

              5.33 msec task-clock:u              #    1.019 CPUs utilized
                 0      context-switches:u        #    0.000 K/sec
                 0      cpu-migrations:u          #    0.000 K/sec
               720      page-faults:u             #    0.135 M/sec
         7,124,080      cycles:u                  #    1.337 GHz
        10,574,787      instructions:u            #    1.48  insn per cycle
         2,309,161      branches:u                #  433.261 M/sec
            58,271      branch-misses:u           #    2.52% of all branches

       0.005228103 seconds time elapsed

       0.003550000 seconds user
       0.002430000 seconds sys
```

to me the extglob alternative seems a lot harder to read. If you have a better way of writing it, please let me know. In terms of performance, both are within margin of error.
