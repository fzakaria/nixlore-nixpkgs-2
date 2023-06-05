From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.shellAliases: document default
Date: Mon, 05 Jun 2023 13:08:24 +0000
Message-ID: <235865.rc1218051060@nixpkgs.nixlore.dev>
In-Reply-To: <235865.patch.53dec9f0a89f@nixpkgs.nixlore.dev>
References: <235865@nixpkgs.nixlore.dev> <235865.patch.53dec9f0a89f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235865#discussion_r1218051060
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -115,6 +115,11 @@ in
>          aliases are added to all users' shells.
>          Aliases mapped to `null` are ignored.
>        '';
> +      default = {
> +        ls = "ls --color=tty";
> +        ll = "ls -l";
> +        l  = "ls -alh";
> +      };

Your change would in fact change the default. I'm not the one to make the call on defaults, and `git blame` shows they have been empty in the past 10 years.

If you want it to show up as an empty attrset on search.nixos.org, make it that.

```suggestion
      default = { };
```
