From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `flake.lib.nixosSystem`: Allow `nixpkgs.system` to be set modularly; improve error message
Date: Tue, 28 Jun 2022 14:02:58 +0000
Message-ID: <177012.rc908523300@nixpkgs.nixlore.dev>
In-Reply-To: <177012.rc908466326@nixpkgs.nixlore.dev>
References: <177012@nixpkgs.nixlore.dev> <177012.rc908466326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177012#discussion_r908523300
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -280,6 +280,11 @@ in
>      system = mkOption {
>        type = types.str;
>        example = "i686-linux";
> +      default =
> +        throwIf
> +          (opt.system.highestPrio == (lib.mkOptionDefault {}).priority)

It was an issue with the derivation scrubbing logic in the docs. I've simplified this.
