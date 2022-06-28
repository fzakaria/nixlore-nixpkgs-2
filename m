From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: clean up the kernel building section a bit
Date: Tue, 28 Jun 2022 14:20:52 +0000
Message-ID: <178565.c1168790497@nixpkgs.nixlore.dev>
In-Reply-To: <178565@nixpkgs.nixlore.dev>
References: <178565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178565#issuecomment-1168790497
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have an additional question/point.

my main approval was that its more clear what to do and how to actually link the kernel with the system (`pkgs.linuxPackagesFor ` wasnt obvious). 
as i am now really playing around with overriding the config, dont you have to pass the customization like this?

```
let
  baseKernel = pkgs.linuxKernel.kernels.linux_5_18;
in  
  linux_custom = baseKernel.override ({
    argsOverride =  {
      autoModules = false;
      kernelPreferBuiltin = true;
      modDirVersion = "5.18.6-shawn1";
      structuredExtraConfig = with pkgs.lib; with pkgs.lib.kernel; {
        PREEMPT = mkForce yes;
        PREEMPT_BUILD = mkForce yes;
        PREEMPT_VOLUNTARY = mkForce no;
        PREEMPT_COUNT = mkForce yes;
        PREEMPTION = mkForce yes;
    };
  };
});
```

That actually gives me:
```
nix-repl> packages.x86_64-linux.linux_custom.modDirVersion
"5.18.6-shawn1"
```

whilst just 

```
  linux_custom = baseKernel.override ({
     modDirVersion = "5.18.6-shawn1";
    [...]
  });
```

prints 

```
nix-repl> packages.x86_64-linux.linux_custom.modDirVersion
"5.18.6"
```

_edit: i noticed, that i cannot randomly override modDirVersion, but i think that its still an issue as my custom config is also not explorable via nix repl._

which looks for me that overriding needs to be passed via `argsOverride` which then possibly has to be updated in the documentation.

Could you please cross check it? Would be glad if the documented way actually works.
hint: as i am currently really try to get that booting, i am not fully at that, so there is possibly something else missing.
i am trying to add a kernel as new package to a flake, which is overriding a shipped one, so maybe its totally unrelated and would work on "just doing overlays".
