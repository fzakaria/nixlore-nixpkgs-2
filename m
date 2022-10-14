From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Fri, 14 Oct 2022 01:01:44 +0000
Message-ID: <176691.rc995242331@nixpkgs.nixlore.dev>
In-Reply-To: <176691.rc994845704@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.rc994845704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r995242331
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

I agree that would be good, but I'm not sure how to do it... At this point, haven't the defaults on `cfg` already been filled in, so it will currently be equal to `config.networking.hostName`? AFAIK it's not possible to tell whether the user did that deliberately or if a default was used?
