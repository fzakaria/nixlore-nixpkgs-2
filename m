From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Sun, 25 Sep 2022 10:37:06 +0000
Message-ID: <176691.rc979388566@nixpkgs.nixlore.dev>
In-Reply-To: <176691.patch.0b67081ad824@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.patch.0b67081ad824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r979388566
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
> @@ -0,0 +1,244 @@
> [...]
> +    # Coverage programs for compiled code such as `cargo-tarpaulin` disable
> +    # ASLR (address space layout randomization) which requires the
> +    # `personality` syscall
> +    # You may want to set this to `true` if not using coverage tooling on
> +    # compiled code
> +    LockPersonality = false;
> +  } // (
> +    if cfg.user == null then { DynamicUser = true; } else { User = cfg.user; }

Isn't this sufficient?

```suggestion
    lib.optionalAttrs (cfg.user != null) { User = cfg.user }
```
