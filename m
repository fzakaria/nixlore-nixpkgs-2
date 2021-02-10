From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Wed, 10 Feb 2021 18:19:51 +0000
Message-ID: <110784.rc573965531@nixpkgs.nixlore.dev>
In-Reply-To: <110784.rc565494675@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.rc565494675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r573965531
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,69 @@ in
> [...]
> +    wantedBy = [ "sshd.service" ];
> +    before = [ "sshd.service" ];
> +    after = [ "network-online.target" ];
> +    wants = [ "network-online.target" ];
> +
> +    script =
> +      let
> +        wget = "${pkgs.wget}/bin/wget --retry-connrefused -t 15 --waitretry=10 --header='Metadata-Flavor: Google'";

According to https://cloud.google.com/compute/docs/storing-retrieving-metadata#querying, you're supposed to fetch it manually. The cloud sdk doesn't seem to have any nice helpers for this either :/
