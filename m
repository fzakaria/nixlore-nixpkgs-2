From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Sun, 03 Jul 2022 00:16:34 +0000
Message-ID: <179500.rc912413028@nixpkgs.nixlore.dev>
In-Reply-To: <179500.rc912327561@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.rc912327561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r912413028
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gf/default.nix b/pkgs/development/tools/misc/gf/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  postPatch = ''
> +    patchShebangs build.sh
> +
> +    if [ ! -z "$extensionFolder" ]; then
> +      echo adding extensions from $extensionFolder;
> +      cp -r "$extensionFolder"/* .
> +    fi
> +  '';

Maybe `cp ${ext} ./${ext.name}` should help...
