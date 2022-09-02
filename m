From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash not found when running nextflow project in NixOs
Date: Fri, 02 Sep 2022 14:12:15 +0000
Message-ID: <188221.c1235555262@nixpkgs.nixlore.dev>
In-Reply-To: <188221@nixpkgs.nixlore.dev>
References: <188221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188221#issuecomment-1235555262
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your nf script is wrong. this works:
```nextflow
// main.nf
nextflow.enable.dsl=2
process sayHello {
  output:
    stdout
  """
  echo hello
  """
}
workflow {
  sayHello | view
}
```
```
nextflow run main.nf 
N E X T F L O W  ~  version 21.10.6
Launching `main.nf` [evil_hoover] - revision: 403516deb9
executor >  local (1)
[ff/1c3dfa] process > sayHello [100%] 1 of 1, failed: 1 ✘
Error executing process > 'sayHello'

Caused by:
  Cannot run program "/bin/bash" (in directory "/tmp/tmp.ufhuIdnYwB/work/ff/1c3dfa9da3c492cc2bad8470e7caaf"): error=2, No such file or directory

Command executed:

  echo hello
```
`/bin/bash` is called from
[nextflow/modules/nextflow/src/main/resources/nextflow/executor/command-run.txt](https://github.com/nextflow-io/nextflow/blob/master/modules/nextflow/src/main/resources/nextflow/executor/command-run.txt)
and others ...
but fixing that is out-of-scope per https://github.com/nextflow-io/nextflow/issues/1598#issuecomment-667835826

we could [rewrite syscalls](https://github.com/geofft/redhook) from
```
[pid 1851702] execve("/bin/bash", ["/bin/bash", "-ue", ".command.run"], 0x7ffd6edc7208 /* 159 vars */ <unfinished ...>
```
to our version of bash
