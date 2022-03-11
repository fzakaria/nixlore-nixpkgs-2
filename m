From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: Allow specifying custom config file
Date: Fri, 11 Mar 2022 10:04:09 +0000
Message-ID: <163658.rc824565288@nixpkgs.nixlore.dev>
In-Reply-To: <163658.patch.799bda94db01@nixpkgs.nixlore.dev>
References: <163658@nixpkgs.nixlore.dev> <163658.patch.799bda94db01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163658#discussion_r824565288
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -168,7 +207,17 @@ in
>              type = listOf str;
>              default = [];
>              description = ''
> -              List of additonal arguments to pass to the daemon.
> +              Kea DHCP-DDNS configuration as a path, see <link xlink:href="https://kea.readthedocs.io/en/kea-${package.version}/arm/ddns.html"/>.

Repurposing `extraArgs` for that use case looks like a copy&paste mistake.
