From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Sat, 02 Jan 2021 23:57:51 +0000
Message-ID: <108032.rc550934817@nixpkgs.nixlore.dev>
In-Reply-To: <108032.rc550741933@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.rc550741933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550934817
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -160,6 +160,63 @@ stdenv.mkDerivation {
> [...]
> +
> +      # journalctl --grep require libpcre so lets provide it
> +      { name = "libpcre2-8.so.0"; pkg = pcre2; }
> +    ];
> +
> +    patchDlOpen = dl: if dl.pkg == null then ''
> +      # remove the dependency on the library by replacing it with an invalid path
> +      for file in $(grep -lr 'dlopen("${dl.name}"' src); do

I think the grep approach is fine for now, we can switch this to a coccinelle script as a followup.
