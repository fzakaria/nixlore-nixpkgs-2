From: "ctem" <ctem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/chrony: add support for Network Time Security (NTS) authentication
Date: Wed, 06 Jan 2021 22:36:43 +0000
Message-ID: <108578.rc552999441@nixpkgs.nixlore.dev>
In-Reply-To: <108578.rc552955414@nixpkgs.nixlore.dev>
References: <108578@nixpkgs.nixlore.dev> <108578.rc552955414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108578#discussion_r552999441
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -39,13 +41,45 @@ in
>          '';
>        };
>  
> +      package = mkOption {

Thank you for your reviews!

@aanderse Because chrony-4.0 is currently only available on unstable, having a `package` option offers a quick way to get it on a system that otherwise follows a stable channel (without having to wait for a backport, etc.). It’s certainly a workaround but might be appreciated by those interested in securing their time server connections ASAP:wink:

Edit: Then again, if overlays are the recommended standard for this level of granularity moving forward, perhaps adding a `package` option is undesirable...
