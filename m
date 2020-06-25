From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Thu, 25 Jun 2020 14:12:36 +0000
Message-ID: <91238.rc445589374@nixpkgs.nixlore.dev>
In-Reply-To: <91238.patch.c37347af7eaa@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev> <91238.patch.c37347af7eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#discussion_r445589374
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -6,6 +6,9 @@ let
>    ids = config.ids;
>    cfg = config.users;
>  
> +  # Check whether a password hash will allow login.
> +  allowsLogin = hash: !(lib.elem hash [ null "*" "!" "!!" ]);

I’d add a comment to each form.
