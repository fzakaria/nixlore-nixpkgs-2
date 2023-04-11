From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Tue, 11 Apr 2023 11:19:55 +0000
Message-ID: <208363.rc1162666922@nixpkgs.nixlore.dev>
In-Reply-To: <208363.patch.c7695805ca3f@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev> <208363.patch.c7695805ca3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#discussion_r1162666922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -1,128 +1,220 @@
> [...]
> +               id
> +             - Systemd compile time options -Dsystem-uid-max= and -Dsystem-gid-max=, used
> +               by systemd for features like ConditionUser=@system and systemd-sysusers
> +          */
> +          options = {
> +            DEFAULT_HOME = mkOption {
> +              description = mdDoc
> +                "Indicate if login is allowed if we can't cd to the home directory.";

```suggestion
              description = mdDoc "Indicate if login is allowed if we can't cd to the home directory.";
```
same for the other options
