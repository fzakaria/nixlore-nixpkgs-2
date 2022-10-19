From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Wed, 19 Oct 2022 10:36:50 +0000
Message-ID: <176691.rc999260621@nixpkgs.nixlore.dev>
In-Reply-To: <176691.rc994845704@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.rc994845704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r999260621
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

Oh I gotcha -- that does make more sense.

Done now in the latest commit. It was a little tricky, I had to make it default to `null` when not present and then check for that when replacing with the attr name. Not sure if there's a more idiomatic way.
