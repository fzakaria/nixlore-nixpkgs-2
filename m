From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable PERSISTENT_KEYRINGS and KEYS_REQUEST_CACHE
Date: Tue, 02 Aug 2022 13:39:20 +0000
Message-ID: <184770.rc935609088@nixpkgs.nixlore.dev>
In-Reply-To: <184770.patch.8db1ad785085@nixpkgs.nixlore.dev>
References: <184770@nixpkgs.nixlore.dev> <184770.patch.8db1ad785085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184770#discussion_r935609088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -497,6 +497,9 @@ let
>        # Depends on MODULE_SIG and only really helps when you sign your modules
>        # and enforce signatures which we don't do by default.
>        SECURITY_LOCKDOWN_LSM = option no;
> +
> +      PERSISTENT_KEYRINGS              = yes;
> +      KEYS_REQUEST_CACHE               = whenAtLeast "5.3" yes;

```suggestion
      # provides a register of persistent per-UID keyrings, useful for encrypting storage pools in stratis
      PERSISTENT_KEYRINGS              = yes;
      # enable temporary caching of the last request_key() result
      KEYS_REQUEST_CACHE               = whenAtLeast "5.3" yes;
```
