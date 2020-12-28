From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 20:06:42 +0000
Message-ID: <107798.rc549472098@nixpkgs.nixlore.dev>
In-Reply-To: <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev> <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#discussion_r549472098
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -148,107 +107,61 @@ in
> [...]
> -        # We need consul.d to exist for consul to start
> -        etc."consul.d/dummy.json".text = "{ }";
> -        systemPackages = [ cfg.package ];
> -      };
> -
> -      systemd.services.consul = {
> -        wantedBy = [ "multi-user.target" ];
> -        after = [ "network.target" ] ++ systemdDevices;

> this service was previously discovering host IP addresses in an unnecessarily complex way, when Consul supports using [`go-sockaddr`](https://github.com/hashicorp/go-sockaddr) templates in configuration

It's unclear to me whether `go-sockaddr` does the equivalent of the removed `++ systemdDevices`, does anyone know more?
