From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Sun, 25 Sep 2022 10:50:01 +0000
Message-ID: <176691.rc979389923@nixpkgs.nixlore.dev>
In-Reply-To: <176691.rc979388566@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.rc979388566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r979389923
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

Yes, I'd suggest to keep `DynamicUser=true` as a default. The manpage (systemd.exec(5)) says for the `DynamicUser=` option:

> The user and group name to use may be configured via User= and Group= (see above). If these options are not used and dynamic user/group allocation is enabled for a unit, the name of the dynamic user/group is implicitly derived from the unit name.

I think that's fine.
