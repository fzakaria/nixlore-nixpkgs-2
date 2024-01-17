From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 17 Jan 2024 00:46:34 +0000
Message-ID: <257733.rc1454271333@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1454271333
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,235 @@
> [...]
> +    users.groups = mkIf (cfg.group == "tachidesk") {
> +      tachidesk = { };
> +    };
> +
> +    users.users = mkIf (cfg.user == "tachidesk") {
> +      tachidesk = {
> +        group = cfg.group;
> +        home = cfg.dataDir;

I do not think a system user should have a home directory. As long as the datadir is readable and writable by the user, that's enough.

```suggestion
```
