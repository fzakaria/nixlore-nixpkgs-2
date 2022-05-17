From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/locate: clarification in warning message
Date: Tue, 17 May 2022 14:23:09 +0000
Message-ID: <173247.rc874884499@nixpkgs.nixlore.dev>
In-Reply-To: <173247.patch.6c1537bb4c40@nixpkgs.nixlore.dev>
References: <173247@nixpkgs.nixlore.dev> <173247.patch.6c1537bb4c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173247#discussion_r874884499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -250,7 +250,7 @@ in
>      };
>  
>      warnings = optional (isMorPLocate && cfg.localuser != null)
> -      "mlocate does not support the services.locate.localuser option; updatedb will run as root. (Silence with services.locate.localuser = null.)"
> +      "mlocate/plocate does not support the services.locate.localuser option; updatedb will run as root. (Silence with services.locate.localuser = null.)"

```suggestion
      "mlocate and plocate do not support the services.locate.localuser option. updatedb will run as root. Silence this warning by setting services.locate.localuser = null."
```
