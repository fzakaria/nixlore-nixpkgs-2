From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Sun, 25 Sep 2022 11:06:52 +0000
Message-ID: <176691.rc979391777@nixpkgs.nixlore.dev>
In-Reply-To: <176691.rc979388566@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.rc979388566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r979391777
X-GitHub-Login: thomasjm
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

These extra rules are potentially confusing -- 

> Note that if User= is specified and the static group with the name exists, then it is required that the static user with the name already exists. Similarly, if Group= is specified and the static user with the name exists, then it is required that the static group with the name already exists.

But okay, I guess it turns on some useful safety mechanisms and you can always turn it off with the `cfg.serviceOverrides` option.
