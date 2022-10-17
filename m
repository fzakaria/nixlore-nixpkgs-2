From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Mon, 17 Oct 2022 07:28:08 +0000
Message-ID: <176691.rc996698025@nixpkgs.nixlore.dev>
In-Reply-To: <176691.rc994845704@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.rc994845704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r996698025
X-GitHub-Login: thomasjm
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

Okay, done in the commits below.

Now in the `github-runners` case, the runner's name gets set to the attr name, which is nicely concise, but there's no way to configure it other than that. In other words, if you define `services.github-runners.foo`, then the runner name is always `foo` and the systemd service name is `github-runner-foo`.

I believe this is fine because the set of valid runner names is (roughly?) the set of valid network hostnames, and any such string can be written as a Nix attr. (Albeit with some syntactic weirdness if you have dots or whatever.)
