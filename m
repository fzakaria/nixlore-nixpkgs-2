From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Wed, 24 Jun 2020 11:52:19 +0000
Message-ID: <91255.rc444838819@nixpkgs.nixlore.dev>
In-Reply-To: <91255.patch.606e41f37a9c@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.patch.606e41f37a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r444838819
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath libs}"
> +
> +    substituteAll ${./ILSpy.desktop} $out/share/applications/ILSpy.desktop
> +
> +  '';
> +
> +  meta = with lib; {
> +    description = ".NET assembly browser and decompiler.";

The `description` shouldn't end in a period (see [here](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes)).
