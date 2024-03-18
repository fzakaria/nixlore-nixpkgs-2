From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx: classifier training hangs & times out
Date: Mon, 18 Mar 2024 19:15:36 +0000
Message-ID: <240591.c2004731894@nixpkgs.nixlore.dev>
In-Reply-To: <240591@nixpkgs.nixlore.dev>
References: <240591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240591#issuecomment-2004731894
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One could of course use an overlay to override BLAS, but that triggers a huge number of rebuilds on most systems. I'm going to see if I can get something working with LD_LIBRARY_PATH.
> 
> So far this seems to actually work! I wasn't able to use the `amd-blis` library due to missing symbols, but `mkl` worked:
> 
> ```nix
> services.paperless.extraConfig = {
>   LD_LIBRARY_PATH = "${lib.getLib pkgs.mkl}/lib";
> };
> ```
> 
> (that will be `services.paperless.settings` in nixos-unstable; I am running 23.11)

How well is this working now? I **might** be experiencing the same issue.
