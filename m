From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] systemd: introduce more options for a more minimal build
Date: Sat, 31 Oct 2020 15:58:28 +0000
Message-ID: <101886.rc515510758@nixpkgs.nixlore.dev>
In-Reply-To: <101886.patch.6dbc23e75ddc@nixpkgs.nixlore.dev>
References: <101886@nixpkgs.nixlore.dev> <101886.patch.6dbc23e75ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101886#discussion_r515510758
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -1,60 +1,110 @@
> [...]
>  , withLocaled ? true
> +, withLogind ? true
> +, withMachined ? true
>  , withNetworkd ? true
> +, withNss ? true
> +, withPCRE2 ? true
> +, withPolkit ? true
> +, withRemote ? false  # has always been disabled on NixOS, upstream version appears broken anyway

In 20.03, the systemd-journal-gatewayd feature was working fine and we have an option in the NixOS module to enable it. Note the `systemd-journal-gatewayd` is turned off when the `REMOTE` option is `false`.
So, i think we should enable it by default.
