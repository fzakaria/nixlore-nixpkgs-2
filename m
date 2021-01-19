From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Tue, 19 Jan 2021 17:18:02 +0000
Message-ID: <109761.rc560346859@nixpkgs.nixlore.dev>
In-Reply-To: <109761.rc559807108@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.rc559807108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r560346859
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -49,6 +49,18 @@ in
>          '';
>        };
>  
> +      settingsFiles = mkOption {

I just realized that since the `-config` option passed to `nomad agent` accepts directories, that I don't think we need a `configDir` option. @lovesegfault LMK what you think here.
