From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Thu, 13 Oct 2022 16:02:54 +0000
Message-ID: <176691.rc994845704@nixpkgs.nixlore.dev>
In-Reply-To: <176691.patch.c2cc9aeafdc4@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.patch.c2cc9aeafdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r994845704
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runners.nix b/nixos/modules/services/continuous-integration/github-runners.nix
> @@ -0,0 +1,51 @@
> [...]
> +    systemd.services = flip mapAttrs' cfg (n: v:
> +      let
> +        svcName = "github-runner-${n}";
> +      in
> +        nameValuePair svcName
> +        (import ./github-runner/service.nix (args // {
> +          inherit svcName;
> +          cfg = v;

I think `cfg.name` should default to `n` in case of multiple runners.
