From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Thu, 25 Jun 2020 14:11:34 +0000
Message-ID: <91238.rc445588633@nixpkgs.nixlore.dev>
In-Reply-To: <91238.patch.c37347af7eaa@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev> <91238.patch.c37347af7eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#discussion_r445588633
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -603,7 +603,16 @@ in {
> [...]
> -    ];
> +    ] ++ flip mapAttrsToList cfg.users (name: user:
> +      {
> +        assertion = (user.hashedPassword != null)
> +                    -> (builtins.match ".*:.*" user.hashedPassword == null);
> +        message = ''
> +          The password hash of user "${name}" contains a ":" character.
> +          This is invalid and would break the login system.

```suggestion
          This is invalid and would break the login system
          because /etc/passwd separates its fields with ":".
```
