From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Sat, 06 May 2023 14:18:02 +0000
Message-ID: <208363.rc1186703687@nixpkgs.nixlore.dev>
In-Reply-To: <208363.patch.c7695805ca3f@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev> <208363.patch.c7695805ca3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#discussion_r1186703687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -1,129 +1,210 @@
> [...]
> +      # lets root in.
> +      useradd = { rootOK = true; };
> +      usermod = { rootOK = true; };
> +      userdel = { rootOK = true; };
> +      groupadd = { rootOK = true; };
> +      groupmod = { rootOK = true; };
> +      groupmems = { rootOK = true; };
> +      groupdel = { rootOK = true; };

```suggestion
      useradd.rootOK = true;
      usermod.rootOK = true;
      userdel.rootOK = true;
      groupadd.rootOK = true;
      groupmod.rootOK = true;
      groupmems.rootOK = true;
      groupdel.rootOK = true;
```
we can cleanup this a little
