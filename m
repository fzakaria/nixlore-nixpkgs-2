From: "kamo104" <kamo104@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Sat, 26 Jul 2025 13:02:42 +0000
Message-ID: <197885.c3121787924@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-3121787924
X-GitHub-Login: kamo104
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I was able to make Frigate find migraphx by setting the `PYTHONPATH` using this overlay:

```nix
nixpkgs.overlays = [
  (self: super: {
    frigate = super.frigate.overrideAttrs (oldAttrs: {
      buildInputs = (oldAttrs.buildInputs or []) ++ [ super.rocmPackages.migraphx ];

      passthru = oldAttrs.passthru // {
        pythonPath = oldAttrs.passthru.pythonPath + ":${super.rocmPackages.migraphx}/lib";
      };
    });
  })
];
```

Unfortunately, I'm unable to go any further. I have a gfx90c GPU which isn’t *officially* supported by ROCm 6 and I get some weird symbol error (probably from the runtime):

```
Jul 26 14:11:43 frigate frigate[550]:   File "/nix/store/qblac0qxynd8drdcw1crc6k39mr3g27m-frigate-0.15.2/lib/python3.12/site-packages/frigate/detectors/plugins/rocm.py", line 75, in __init__
Jul 26 14:11:43 frigate frigate[550]:     import migraphx
Jul 26 14:11:43 frigate frigate[550]: ImportError: /nix/store/bpbgffpm52d13pqc4m2nx6nwldrvpx1x-migraphx6.3.3/lib/../lib/migraphx/lib/libmigraphx_gpu.so.2011000: undefined symbol: _ZN8migraphx14version_2_11_03gpu17is_module_fusibleERKNS0_6moduleERKNS1_7contextERKNS0_5valueE
```
