From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Fri, 20 Jan 2023 14:56:51 +0000
Message-ID: <210666.rc1082661228@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1082661228
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,238 @@
> [...]
> +      (
> +        if v.class == null
> +        then n
> +        else v.class
> +      )
> +      == "Smb"
> +      && v.enabled)
> +    cfg.checks)

more style nits:
```suggestion
    (filterAttrs
      (n: v: v.enabled && (if v.class == null then n else v.class) == "Smb")
      cfg.checks)
```
this seems a little more readable, but in the end it's probably personal preference
