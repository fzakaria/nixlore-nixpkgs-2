From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Replace make-etc.sh with nix and bash
Date: Fri, 23 Jul 2021 10:03:48 +0000
Message-ID: <131102.rc675452773@nixpkgs.nixlore.dev>
In-Reply-To: <131102.patch.eb7120dc7996@nixpkgs.nixlore.dev>
References: <131102@nixpkgs.nixlore.dev> <131102.patch.eb7120dc7996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131102#discussion_r675452773
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -8,21 +8,61 @@ let
> [...]
> -    targets = map (x: x.target) etc';
> -    modes = map (x: x.mode) etc';
> -    users  = map (x: x.user) etc';
> -    groups  = map (x: x.group) etc';
> -  };
> +    # This is needed for the systemd module
> +    passthru.targets = map (x: x.target) etc';
> +  } /* sh */ ''

Just curious: do you have an editor with working fenced syntax highlighting for Nix?
