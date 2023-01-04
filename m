From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Wed, 04 Jan 2023 13:27:10 +0000
Message-ID: <201907.rc1061480944@nixpkgs.nixlore.dev>
In-Reply-To: <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1061480944
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -188,46 +194,74 @@ in
> [...]
> +              type = bool;
> +
> +              default = true;
> +              description = lib.mdDoc "Whether to enable this jail.";
> +            };
> +
> +            filter = mkOption {
> +              type = oneOf [ null str configFormat.type ];

```suggestion
              type = nullOr (oneOf [ str configFormat.type ]);
```

(The manual build would have caught this if it wasn't for https://github.com/NixOS/nixpkgs/issues/207962)
