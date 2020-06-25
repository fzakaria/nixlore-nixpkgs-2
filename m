From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Thu, 25 Jun 2020 17:37:38 +0000
Message-ID: <91238.rc445726558@nixpkgs.nixlore.dev>
In-Reply-To: <91238.rc445589892@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev> <91238.rc445589892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#discussion_r445726558
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -635,15 +638,13 @@ in {
>            content = "${base64}${sep}${base64}";
>            mcf = "^${sep}${scheme}${sep}${content}$";
>          in
> -        if (user.hashedPassword != null   # login disabled
> +        if (allowsLogin user.hashedPassword
>              && user.hashedPassword != ""  # login without password
>              && builtins.match mcf user.hashedPassword == null)

If you mean the empty string, it's different: it's a special value but it does allow login, so it's not in `allowsLogin`.
