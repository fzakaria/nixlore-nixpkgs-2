From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc + json-glib: fix cross-compilation
Date: Tue, 06 Apr 2021 00:48:01 +0000
Message-ID: <117914.rc607415311@nixpkgs.nixlore.dev>
In-Reply-To: <117914.patch.8e14bce57181@nixpkgs.nixlore.dev>
References: <117914@nixpkgs.nixlore.dev> <117914.patch.8e14bce57181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117914#discussion_r607415311
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
> @@ -14,25 +14,35 @@
> [...]
>      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
>      sha256 = "092g2dyy1hhl0ix9kp33wcab0pg1qicnsv0cj5ms9g9qs336cgd3";
>    };
>  
> +  strictDeps = true;
> +
> +  depsBuildBuild = [
> +    pkg-config

Not sure how `pkg-config`'s target figures in things but I would expect `nativeBuildInputs` to work here as well.
