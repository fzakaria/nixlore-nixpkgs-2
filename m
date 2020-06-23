From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Tue, 23 Jun 2020 14:27:39 +0000
Message-ID: <91238.rc444267237@nixpkgs.nixlore.dev>
In-Reply-To: <91238.rc443721352@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev> <91238.rc443721352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#discussion_r444267237
X-GitHub-Login: jtojnar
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

Yeah, user using `users.users.<name>.hashedPassword` that is not a hash will lock themselves out if they miss the warning so the assertion still makes sense. It is even too narrow here – I use `*` as a root’s hash and this would not save me. Not sure we can extend it much further without causing false positives, though.
