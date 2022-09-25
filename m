From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Sun, 25 Sep 2022 10:45:06 +0000
Message-ID: <176691.rc979389374@nixpkgs.nixlore.dev>
In-Reply-To: <176691.rc979388566@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.rc979388566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r979389374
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

Well, the original behavior when no `cfg.user` is specified includes `DynamicUser = true`. Why would you want to remove that?

Unless you're suggesting (reading your earlier comment) that we keep `DynamicUser = true` up above? In which case we could end up with both `DynamicUser` and `User` set. I looked it up and the interaction between the two [made my head hurt](https://unix.stackexchange.com/questions/635027/systemd-dynamicuser-vs-user). So I'd rather just have one or the other.
