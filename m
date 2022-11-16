From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: Create superuser idempotently
Date: Wed, 16 Nov 2022 01:18:55 +0000
Message-ID: <188843.rc1023409028@nixpkgs.nixlore.dev>
In-Reply-To: <188843.patch.c9ecab1ded68@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev> <188843.patch.c9ecab1ded68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843#discussion_r1023409028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -98,15 +98,20 @@ in
> [...]
>          before added to the environment, everything else is passed as a string.
> 
>          See <https://healthchecks.io/docs/self_hosted_configuration/>
>          for a full documentation of settings.
> 
> -        We add two variables to this list inside the packages `local_settings.py.`
> +        We add three variables to this list inside the packages `local_settings.py`.
> +        - EMAIL_HOST_PASSWORD_FILE to read EMAIL_HOST_PASSWORD from a file at runtime and keep it out of /nix/store.

```suggestion
        - EMAIL_HOST_PASSWORD_FILE to read EMAIL_HOST_PASSWORD from a file at runtime and to be able to keep it out of the nix store.
```
