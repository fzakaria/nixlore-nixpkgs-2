From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Fri, 25 Mar 2022 07:57:25 +0000
Message-ID: <165636.c1078752659@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1078752659
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this morning I cracked building mesa from source. I retrieve `mesa-git` from an input to my flake setup, and then I have this in `configuration.nix`:
```
    nixpkgs.config.packageOverrides = pkgs: {
      mesa = ((pkgs.mesa.override {
        driDrivers = [];
      }).overrideAttrs (attrs: {
        name = "mesa-git";
        src = mesa-git;
      }));
    };
```
As people theorised though, this results in trying to recompile things like my web browser. For the record I'm fine with compiling mesa drivers, that took 4 minutes. What I don't want to do is recompile entire *programs* (especially browsers). Whether I can find a way of simply replacing drivers in-place or not will dictate whether I continue this attempt or whether I just go back to the drivers in unstable.

I've tried to understand what has been discussed overnight but am I wrong in thinking that I'd need to `VK_ICD_FILENAMES` for every program? Or is this something I could just write in my config and all programs will see it?
