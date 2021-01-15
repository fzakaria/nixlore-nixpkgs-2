From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 22:02:00 +0000
Message-ID: <109461.rc558616043@nixpkgs.nixlore.dev>
In-Reply-To: <109461.rc558427691@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.rc558427691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558616043
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -92,14 +90,9 @@ stdenv.mkDerivation rec {
>    # add a symlink to fake things so that both variants work the same way. this
>    # is also needed at build time for the test suite.
>    postBuild   = "ln -sfv ${abc-verifier}/bin/abc ./yosys-abc";
> -  postInstall = ''
> -    ln -sfv ${abc-verifier}/bin/abc $out/bin/yosys-abc
> +  postInstall = "ln -sfv ${abc-verifier}/bin/abc $out/bin/yosys-abc";

Not committing this.
