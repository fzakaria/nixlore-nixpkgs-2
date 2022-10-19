From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Wed, 19 Oct 2022 07:33:14 +0000
Message-ID: <176691.rc999045488@nixpkgs.nixlore.dev>
In-Reply-To: <176691.rc994845704@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.rc994845704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r999045488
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

Thanks for adding those changes. I had the chance to review the current status of this PR again. I think we're almost good to go 🙂 

> Now in the `github-runners` case, the runner's name gets set to the attr name, which is nicely concise, but there's no way to configure it other than that. In other words, if you define `services.github-runners.foo`, then the runner name is always foo and the systemd service name is `github-runner-foo`.

I don't think we should ignore the `name` option for `github-runners` definitions altogether. I'd much more prefer having the `name` option default to the attribute's name. In the following example, I'd expect a registration of a new runner (and systemd service) as `bar`, not as `foo`.

```
services.github-runners."foo" = {
  enable = true;
  name = "bar";
  url = "https://github.com/veehaitch/testus-maximus";
  tokenFile = "/run/github-token";
};
```

Currently, this example will silently use `foo`, ignoring `name = "bar"` entirely. I think it should be vice versa: if `name` is set, don't bother with the attribute name of the runner definition.
