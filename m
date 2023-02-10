From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.36.1 -> 1.37.1
Date: Fri, 10 Feb 2023 14:45:36 +0000
Message-ID: <204458.c1425907307@nixpkgs.nixlore.dev>
In-Reply-To: <204458@nixpkgs.nixlore.dev>
References: <204458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204458#issuecomment-1425907307
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `netdata` the auto update cannot work. Updating the version and hash is not enough. Some additional work is required:

```
$ nix-build -A netdata
this derivation will be built:
  /nix/store/fybbvhg9v3mnnd8qaad7v5q9p6h4k403-netdata-1.38.0.drv
building '/nix/store/fybbvhg9v3mnnd8qaad7v5q9p6h4k403-netdata-1.38.0.drv'...
unpacking sources
unpacking source archive /nix/store/lags298jsc585p44w39y0rj7kb5nr2vj-source
source root is source
patching sources
applying patch /nix/store/x2s1gyqdy58jf4ikkp5wll67p32xahwj-no-files-in-etc-and-var.patch
patching file collectors/Makefile.am
Hunk #1 succeeded at 30 (offset -2 lines).
patching file collectors/charts.d.plugin/Makefile.am
patching file collectors/ebpf.plugin/Makefile.am
patching file collectors/python.d.plugin/Makefile.am
patching file collectors/statsd.plugin/Makefile.am
patching file health/Makefile.am
patching file system/Makefile.am
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file system/Makefile.am.rej
patching file web/Makefile.am
error: builder for '/nix/store/fybbvhg9v3mnnd8qaad7v5q9p6h4k403-netdata-1.38.0.drv' failed with exit code 1;
       last 10 log lines:
       > patching file collectors/ebpf.plugin/Makefile.am
       > patching file collectors/python.d.plugin/Makefile.am
       > patching file collectors/statsd.plugin/Makefile.am
       > patching file health/Makefile.am
       > patching file system/Makefile.am
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file system/Makefile.am.rej
       > patching file web/Makefile.am
       For full logs, run 'nix log /nix/store/fybbvhg9v3mnnd8qaad7v5q9p6h4k403-netdata-1.38.0.drv'.
```

For `go.d.plugin` my guess is that since the attribute is not directly exposed it cannot be found.
