From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Thu, 31 Dec 2020 17:06:36 +0000
Message-ID: <108032.rc550564111@nixpkgs.nixlore.dev>
In-Reply-To: <108032.rc550562209@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.rc550562209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550564111
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -160,6 +160,63 @@ stdenv.mkDerivation {
> [...]
> +      { name = "libpcre2-8.so.0"; pkg = pcre2; }
> +    ];
> +
> +    patchDlOpen = dl: if dl.pkg == null then ''
> +      # remove the dependency on the library by replacing it with an invalid path
> +      for file in $(grep -lr 'dlopen("${dl.name}"' src); do
> +        echo "patching dlopen(\"${dl.name}\", …) in $file"
> +        substituteInPlace "$file" --replace 'dlopen("${dl.name}"' 'dlopen("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/invalid.so"'

That sounds reasonable. I'll add that.
