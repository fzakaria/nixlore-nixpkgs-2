From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 15 Oct 2022 15:42:10 +0000
Message-ID: <191768.rc996321760@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc996033076@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc996033076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996321760
X-GitHub-Login: KFearsoff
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

I haven't found VM tests to be very expensive, the whole Grafana test suit takes about a minute to run on my 16GB RAM i5-10600 setup. It might be much better with #195830 merged.
Truth be told, I'm just not sure about my testing skills. Should I try to refactor the tests to use only a couple VMs in a separate commit? That would be most handy.
