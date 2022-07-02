From: "0xd61" <0xd61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Sat, 02 Jul 2022 23:45:54 +0000
Message-ID: <179500.rc912411227@nixpkgs.nixlore.dev>
In-Reply-To: <179500.rc912327561@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.rc912327561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r912411227
X-GitHub-Login: 0xd61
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

Thanks for your suggestions. This helps a lot, however with this approach the filenames are prefixed with the nix-hash (e.g. 3p75yihvn1k56ax019i0grqvwg4fja2s-extensions.cpp). Is there a simple way to rename them to the original filename? Simply checking for the "-" will not work if the filename also has a dash in it. Otherwise the preprocessor magic does not recognize the files.
