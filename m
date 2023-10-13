From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: remove deprecated libevent
Date: Fri, 13 Oct 2023 10:23:25 +0000
Message-ID: <256738.rc1358078533@nixpkgs.nixlore.dev>
In-Reply-To: <256738.patch.ccb0f8712921@nixpkgs.nixlore.dev>
References: <256738@nixpkgs.nixlore.dev> <256738.patch.ccb0f8712921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256738#discussion_r1358078533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -779,8 +779,10 @@ in
> [...]
>        admins = ${toLua cfg.admins}
>  
> -      -- we already build with libevent, so we can just enable it for a more performant server
> -      use_libevent = true
> +      ${ optionalString cfg.package.withLibevent ''
> +        -- libevent was opted into (default is "epoll")
> +        network_backend = "event"
> +      '' }

```suggestion
```
we might as well remove this
