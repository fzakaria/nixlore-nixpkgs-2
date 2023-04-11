From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Tue, 11 Apr 2023 11:18:35 +0000
Message-ID: <208363.rc1162665692@nixpkgs.nixlore.dev>
In-Reply-To: <208363.patch.c7695805ca3f@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev> <208363.patch.c7695805ca3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#discussion_r1162665692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -1,128 +1,220 @@
> [...]
> -        userdel = { rootOK = true; };
> -        groupadd = { rootOK = true; };
> -        groupmod = { rootOK = true; };
> -        groupmems = { rootOK = true; };
> -        groupdel = { rootOK = true; };
> -        login = { startSession = true; allowNullPassword = true; showMotd = true; updateWtmp = true; };
> -        chpasswd = { rootOK = true; };
> +      "login.defs".source = configFile;

```suggestion
      "login.defs".source = pkgs.writeText "login.defs" (toKeyValue cfg.settings);;
```
