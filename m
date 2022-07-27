From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: update example to merge with defaults
Date: Wed, 27 Jul 2022 07:23:33 +0000
Message-ID: <178298.rc930708527@nixpkgs.nixlore.dev>
In-Reply-To: <178298.patch.ea5467da29b6@nixpkgs.nixlore.dev>
References: <178298@nixpkgs.nixlore.dev> <178298.patch.ea5467da29b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178298#discussion_r930708527
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-agent.nix b/nixos/modules/services/monitoring/grafana-agent.nix
> @@ -61,45 +61,50 @@ in
>          };

I think to have them merged, you can move the defaults to `config` section of this module and have them set using `lib.mkDefault`. Than they should get merged with the users supplied configuration but still be overridden without having to use `lib.mkForce`.
