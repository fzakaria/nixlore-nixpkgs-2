From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempo: expands the module
Date: Wed, 07 Sep 2022 01:04:13 +0000
Message-ID: <189396.rc964291842@nixpkgs.nixlore.dev>
In-Reply-To: <189396.rc962333187@nixpkgs.nixlore.dev>
References: <189396@nixpkgs.nixlore.dev> <189396.rc962333187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189396#discussion_r964291842
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/tracing/tempo.nix b/nixos/modules/services/tracing/tempo.nix
> @@ -1,60 +1,546 @@
> [...]
> +
> +    extraConfig = mkOption {
> +      type = attrs;
> +      default = {};
> +      description = mdDoc ''
> +        Extra configuration to pass to Tempo service.
>          See https://grafana.com/docs/tempo/latest/configuration/ for available options.
>        '';

The PR code is from some initial work at getting a monolithic tempo service running with a few common options. A colleague expressed interest in this module to avoid having to create a working Tempo config from scratch when not that familiar with it yet and also not having much time to research the details.  I've looked over RFC42.  If I've understood correctly, it seems like I should be be able to refactor this to be more aligned with RFC42 and still provide a basic working config without much Tempo user knowledge required.  If so, then I'll do this in the near future as I can find some time.
