From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Fri, 14 Oct 2022 01:39:43 +0000
Message-ID: <176691.rc995258430@nixpkgs.nixlore.dev>
In-Reply-To: <176691.rc994849690@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.rc994849690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r995258430
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -1,396 +1,28 @@
> [...]
> -      '';
> -      default = false;
> -    };
> -  };
> +{
> +  options.services.github-runner = import ./github-runner/options.nix args;
>  
>    config = mkIf cfg.enable {

~~Hmm, I'm trying it but I'm having trouble, any chance you can see the problem? https://github.com/codedownio/nixpkgs/commit/9b399deb2713c1ef6c70f38379016b70d59c0a31~~

~~I thought this would be the proper way to delegate to `services.github-runners.*` but I'm getting `error: The option 'services.github-runner.tokenFile' is used but not defined.`~~

Never mind, it works! Just added the commit.
