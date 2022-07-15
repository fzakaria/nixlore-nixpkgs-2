From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/jenkins: Introduce declarative credentials management
Date: Fri, 15 Jul 2022 08:58:38 +0000
Message-ID: <121958.rc921964106@nixpkgs.nixlore.dev>
In-Reply-To: <121958.patch.46180e30bf8e@nixpkgs.nixlore.dev>
References: <121958@nixpkgs.nixlore.dev> <121958.patch.46180e30bf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121958#discussion_r921964106
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/credentials.nix b/nixos/modules/services/continuous-integration/jenkins/credentials.nix
> @@ -0,0 +1,247 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf (jenkinsCfg.enable && cfg.enable) {
> +    assertions = [
> +      { assertion = jenkinsCfg.withCLI;

Instead of having this assertion that withCLI must be true, you can use an absolute path to the `jenkins-cli` program: `${pkgs.jenkins}/bin/jenkins-cli`.
