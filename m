From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix build blocked by deadlocked python tests
Date: Sat, 18 Feb 2023 05:22:35 +0000
Message-ID: <217247.c1436138190@nixpkgs.nixlore.dev>
In-Reply-To: <217247@nixpkgs.nixlore.dev>
References: <217247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217247#issuecomment-1436138190
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the issue again with https://github.com/NixOS/nixpkgs/pull/216399. 2 package builds where blocked. They did only `sched_yield` calls.

python310Packages.opensfm
python311Packages.opensfm

Build not finished after 3.5 hours! Killing one build did not help to unblock the other.

The issue is also reproducible when building one package alone!

`nix-build . -A python310Packages.opensfm`

The pytests get stuck at 75%:

```
...
opensfm/test/test_dense.py ..                                            [ 55%]
opensfm/test/test_geo.py .....                                           [ 57%]
opensfm/test/test_geometry.py ....                                       [ 59%]
opensfm/test/test_io.py .........                                        [ 62%]
opensfm/test/test_matching.py ......                                     [ 65%]
opensfm/test/test_multiview.py .........                                 [ 68%]
opensfm/test/test_pairs_selection.py .........                           [ 72%]
opensfm/test/test_reconstruction_alignment.py ........                   [ 75%]
opensfm/test/test_reconstruction_incremental.py Terminated
```

When i look into it with strace, it has 5 threads. Maybe they create the deadlock.

```
[root@gaming:~]# strace -f -c -p 2468163
strace: Process 2468163 attached with 5 threads
^Cstrace: Process 2468163 detached
strace: Process 2468290 detached
strace: Process 2468291 detached
strace: Process 2468292 detached
strace: Process 2475812 detached
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- ----------------
100.00   20.227928           7   2786017           sched_yield
------ ----------- ----------- --------- --------- ----------------
100.00   20.227928           7   2786017           total
```

When i started the build again, it worked successfully.

I also learned that deadlocks are a common issue in Python. So maybe we have to report them to the affected packages.

https://pythonspeed.com/articles/python-multiprocessing/
https://rachelbythebay.com/w/2011/06/07/forked/
https://github.com/python/cpython/issues/50970
https://docs.python.org/3/library/multiprocessing.html#contexts-and-start-methods
https://github.com/orgs/python/projects/12/views/1
