From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Thu, 15 Jun 2023 12:26:13 +0000
Message-ID: <237908.rc1230932281@nixpkgs.nixlore.dev>
In-Reply-To: <237908.rc1230870158@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.rc1230870158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1230932281
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,102 +1,112 @@
> [...]
> +    pango
>      gtk3
>      libdrm
> -    pango
> +    libevdev
> +    libxkbcommon
> +    xorg.xkeyboardconfig
> +    libxslt

I'd based this on @Kranzes's work which seems to have moved that (I did not intentionally move it). I'm testing adding `strictDeps = true` to the derivation now so we don't have this confusion in the future (and also make it more likely that cross works)
