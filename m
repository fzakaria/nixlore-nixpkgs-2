From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Fri, 14 Oct 2022 18:32:45 +0000
Message-ID: <191768.rc996033076@nixpkgs.nixlore.dev>
In-Reply-To: <191768.patch.5ea8f47014f9@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.patch.5ea8f47014f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996033076
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grafana/default.nix b/nixos/tests/grafana/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  provision-datasources = import ./provision-datasources { inherit system pkgs; };
> +  provision-dashboards = import ./provision-dashboards { inherit system pkgs; };
> +  provision-notifiers = import ./provision-notifiers.nix { inherit system pkgs; };
> +  provision-rules = import ./provision-rules { inherit system pkgs; };
> +  provision-contact-points = import ./provision-contact-points { inherit system pkgs; };
> +  provision-policies = import ./provision-policies { inherit system pkgs; };
> +  provision-templates = import ./provision-templates { inherit system pkgs; };
> +  provision-mute-timings = import ./provision-mute-timings { inherit system pkgs; };

VM tests are quite expensive. Why should we create a VM for each test-case wouldn't it be sufficient to do it in one test?
