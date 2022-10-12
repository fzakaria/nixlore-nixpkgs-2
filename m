From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmagent: init at 1.82.0
Date: Wed, 12 Oct 2022 19:06:15 +0000
Message-ID: <195205.rc993807142@nixpkgs.nixlore.dev>
In-Reply-To: <195205.patch.28d2fcc400c2@nixpkgs.nixlore.dev>
References: <195205@nixpkgs.nixlore.dev> <195205.patch.28d2fcc400c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195205#discussion_r993807142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vmagent.nix b/nixos/modules/services/monitoring/vmagent.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # Create group if set to default
> +    users.groups = mkIf (cfg.group == "vmagent") { vmagent = { }; };
> +
> +    # Create user if set to default
> +    users.users = mkIf (cfg.user == "vmagent") {
> +      vmagent = {
> +        group = cfg.group;
> +        shell = pkgs.bashInteractive;

```suggestion
```
This is not an interactive user, so we don't need a login shell.
