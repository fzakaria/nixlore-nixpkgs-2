From: "davidwilemski" <davidwilemski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atop: atopgpud fails to start when programs.atop.atopgpu.enable is true
Date: Sat, 07 Jan 2023 04:59:24 +0000
Message-ID: <209416.c1374379804@nixpkgs.nixlore.dev>
In-Reply-To: <209416@nixpkgs.nixlore.dev>
References: <209416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209416#issuecomment-1374379804
X-GitHub-Login: davidwilemski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When looking into this, I did a search for nvidia-ml in [nixpkgs search](https://search.nixos.org/packages?channel=22.11&from=0&size=50&sort=relevance&type=packages&query=nvidia-ml) and was surprised to see `nvidia-ml-py`, a different python package than the one that `atop` depends on. Atop depends on [`pynvml`](https://github.com/NixOS/nixpkgs/blob/a518c77148585023ff56022f09c4b2c418a51ef5/pkgs/os-specific/linux/atop/default.nix#L34) instead. This was initially confusing to me but looking at each of these packages in PyPI, I found they were both owned by Nvidia and are supposedly the same interface. Deeper inspection showed this to be more or less the case, though the `nvidia-ml-py` package appears to have more recent updates

This initially lead me astray as I attempted overrides on the atop package to replace `pynvml` with `nvidia-ml-py` which fixed the issue with finding the shared object but didn't completely fix the problem as I then ran into a Python exception about decoding strings from bytes. (This was a Python 2 vs 3 compatibility thing, it seems `atop` implements that compatibility since the Nvidia library didn't but the more recent versions of `nvidia-ml-py` _do_ have Python 3 compatibility and so the `atop` compatibility layer failed.) In the end, that side path doesn't really matter (though I was also able to fix the atop gpu functionality by switching to that package and then writing a patch in the `atop` nix derivation to fix the Python error).

Examination of the `nvidia-ml-py` package in nixpkgs revealed the issue - `nvidia-ml-py` has a patch to fix loading the `libnvidia-ml` library for NixOS whereas the current packaging of `pynvml` _does not_ include a version of that patch. 

Implementing a similar patch for `pynvml` locally and overriding the `pynvml` package with my patch, and then overriding the `pythonPath` package with my custom `pynvml` package resulted in successfully executing `atopgpud`:

```console
dtw@faolin ~> systemctl status atopgpu.service
● atopgpu.service - Atop GPU stats daemon
     Loaded: loaded (/etc/systemd/system/atopgpu.service; linked; preset: enabled)
     Active: active (exited) since Fri 2023-01-06 22:15:51 CST; 13s ago
       Docs: man:atopgpud(8)
    Process: 772192 ExecStart=/nix/store/jcl1q9g7jasb88hm3nsrhsv0yvacsbg3-atop-2.7.1/bin/atopgpud (code=exited, status=0/SUCCESS)
   Main PID: 772192 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 104.0K read, 0B written
      Tasks: 2 (limit: 38424)
     Memory: 19.7M
        CPU: 68ms
     CGroup: /system.slice/atopgpu.service
             └─772196 /nix/store/lbn7f0d2k36i4bgfdrjdwj7npy3r3h5d-python3-3.10.8/bin/python3 -Es /nix/store/jcl1q9g7jasb88hm3nsrhsv0yvacsbg3-atop-2.7.1/bin/.atopgpud-wrapped

Jan 06 22:15:51 faolin systemd[1]: Starting Atop GPU stats daemon...
Jan 06 22:15:51 faolin .atopgpud-wrapp[772196]: atopgpud INFO: Number of GPUs: 1
Jan 06 22:15:51 faolin .atopgpud-wrapp[772196]: atopgpud INFO: Initialization succeeded
Jan 06 22:15:51 faolin systemd[1]: Finished Atop GPU stats daemon.
```

I was then able to view GPU utilization in atop!

![image](https://user-images.githubusercontent.com/403152/211131824-ea373701-d304-46d9-bed0-f9d73c112a3e.png)


I suppose this boils down to a bug in the packaging of `pynvml`, not sure if that warrants a separate issue but either way I can put a PR up with the patch for loading the shared library as a starting point. Not sure if there's a more ideal fix.
