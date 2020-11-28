From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sat, 28 Nov 2020 21:08:32 +0000
Message-ID: <105098.rc532106923@nixpkgs.nixlore.dev>
In-Reply-To: <105098.patch.4ad359662c4e@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev> <105098.patch.4ad359662c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#discussion_r532106923
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -867,34 +944,25 @@ in
> [...]
> -
> +    security.pam.services = {
> +      other.entries = let
> +        rules = [{ control = "required"; path = "pam_warn.so"; }
> +                 { control = "required"; path = "pam_deny.so"; }];
> +      in listToAttrs (map (t: nameValuePair t rules) [ "auth" "account" "password" "session" ]);
> +
> +      # Most of these should be moved to specific modules.

I wonder where those would end up...
