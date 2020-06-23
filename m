From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Tue, 23 Jun 2020 07:51:59 +0000
Message-ID: <91238.rc444030659@nixpkgs.nixlore.dev>
In-Reply-To: <91238.rc443721352@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev> <91238.rc443721352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#discussion_r444030659
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -588,7 +593,7 @@ in {
>               || cfg.group == "wheel"
>               || elem "wheel" cfg.extraGroups)
>              &&
> -            ((cfg.hashedPassword != null && cfg.hashedPassword != "!")
> +            (cfg.hashedPassword != null

There are two possible cases I can think of:
- using the deprecated `security.initialRootPassword` "!" will be turned into a null, so it's covered
- using `users.users.<name>.hashedPassword` or similar, "!" will issue the warning about possibly being locked out.

But yes, it would be better is someone familiar with this module would comment.
