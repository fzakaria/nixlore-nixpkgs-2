From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/jenkins: Introduce declarative credentials management
Date: Fri, 15 Jul 2022 09:01:35 +0000
Message-ID: <121958.rc921966583@nixpkgs.nixlore.dev>
In-Reply-To: <121958.patch.46180e30bf8e@nixpkgs.nixlore.dev>
References: <121958@nixpkgs.nixlore.dev> <121958.patch.46180e30bf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121958#discussion_r921966583
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/credentials.nix b/nixos/modules/services/continuous-integration/jenkins/credentials.nix
> @@ -0,0 +1,247 @@
> [...]
> +        JENKINS_URL =
> +          "http://${jenkinsCfg.listenAddress}:${toString jenkinsCfg.port}${jenkinsCfg.prefix}";
> +      };
> +
> +      script =
> +        let
> +          _jenkinsCLI = {
> +            auth = "-auth admin:\"$(cat ${jenkinsCfg.home}/secrets/initialAdminPassword)\"";

TODO: Check that initialAdminPassword gets created if `-Djenkins.install.runSetupWizard=false` is used.
