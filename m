From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on RISC-V
Date: Mon, 26 Apr 2021 17:50:02 +0000
Message-ID: <101651.c827030339@nixpkgs.nixlore.dev>
In-Reply-To: <101651@nixpkgs.nixlore.dev>
References: <101651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-827030339
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got confused with my paths. It turns out I am having trouble getting a nix shell with a gcc cross compiler toolchain with x8664 as my host and riscv64 as my target. It seems to be more involved than just defining a cross system like this:

```nix
      riscvPkgs = import nixpkgs {                                 
        localSystem = "${system}";                                           
        crossSystem = {
          config = "riscv64-unknown-linux-gnu";                 
            abi = "lp64d";                                            
        };                                   
      }; 
```
      
And then passing in `riscvPkgs.pkgs` as a `nativeBuildInput` to nixpkgs.pkgs.mkShell. This gets me a riscv gcc toolchain that only runs on riscv.
