From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-rbw: 1.1.0 -> 1.2.0
Date: Thu, 17 Aug 2023 14:46:09 +0000
Message-ID: <248543.rc1297331421@nixpkgs.nixlore.dev>
In-Reply-To: <248543.patch.959b599227fd@nixpkgs.nixlore.dev>
References: <248543@nixpkgs.nixlore.dev> <248543.patch.959b599227fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248543#discussion_r1297331421
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
> @@ -1,28 +1,67 @@
> [...]
> +  ] ++ lib.optionals x11Support [
> +    xclip
> +    xdotool
> +  ];
> +
> +  wrapper_flags =
> +    lib.optionalString waylandSupport "--typer wtype --clipboarder wl-copy"
> +    ++ lib.optionalString x11Support "--typer xdotool --clipboarder xclip";

```suggestion
    + lib.optionalString x11Support "--typer xdotool --clipboarder xclip";
```

Oh, the ye olde double plus in strings...
