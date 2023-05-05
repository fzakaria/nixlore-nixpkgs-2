From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qucs-s: 0.0.22 -> 1.0.2
Date: Fri, 05 May 2023 12:31:29 +0000
Message-ID: <223378.c1536193106@nixpkgs.nixlore.dev>
In-Reply-To: <223378@nixpkgs.nixlore.dev>
References: <223378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223378#issuecomment-1536193106
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bumped to 1.0.2. @Luz @Tungsten842 can you please check it still finds the ngspice by default for you? For some reason mine does not find `ngspice` command, which should be on the PATH as ensured by the wrapper... I could swear it worked on the other machine... Judging by strace, it does not try the PATH:
> 
> ```
> $ strace ./result/bin/qucs-s 2> strace.txt  
> # run a simulation
> $ cat strace.txt | grep ngspice                                                                                                                                                                                                                                                                                                             
> openat(AT_FDCWD, "/nix/store/6l00n6isj6b70yfg02vki4676i7xg15f-qucs-s-1.0.2/share/qucs-s/library//ngspice.blacklist", O_RDONLY|O_CLOEXEC) = 12
> openat(AT_FDCWD, "/nix/store/6l00n6isj6b70yfg02vki4676i7xg15f-qucs-s-1.0.2/share/qucs-s/library//ngspice.blacklist", O_RDONLY|O_CLOEXEC) = 12
> access("/nix/store/6l00n6isj6b70yfg02vki4676i7xg15f-qucs-s-1.0.2/bin/ngspice", F_OK) = -1 ENOENT (No such file or directory)
> access("/nix/store/6l00n6isj6b70yfg02vki4676i7xg15f-qucs-s-1.0.2/bin/ngspice", F_OK) = -1 ENOENT (No such file or directory)
> access("/nix/store/6l00n6isj6b70yfg02vki4676i7xg15f-qucs-s-1.0.2/share/qucs-s/xspice_cmlib/include/ngspice_mathfunc.inc", F_OK) = 0
> openat(AT_FDCWD, "/home/maverick/Desktop/test-qucs.dat.ngspice", O_WRONLY|O_CREAT|O_TRUNC|O_CLOEXEC, 0666) = 19
> access("/nix/store/6l00n6isj6b70yfg02vki4676i7xg15f-qucs-s-1.0.2/share/qucs-s/xspice_cmlib/include/ngspice_mathfunc.inc", F_OK) = 0
> openat(AT_FDCWD, "/home/maverick/Desktop/test-qucs.dat.ngspice", O_WRONLY|O_CREAT|O_TRUNC|O_CLOEXEC, 0666) = 19
> ```

It does find it for me, I think that you can rebase on top of master and check if it works, in the meantime you could also squash everything in to one commit.
