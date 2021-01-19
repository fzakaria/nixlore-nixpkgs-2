From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Tue, 19 Jan 2021 12:41:14 +0000
Message-ID: <109761.rc560148728@nixpkgs.nixlore.dev>
In-Reply-To: <109761.rc559807108@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.rc559807108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r560148728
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

I don't think users need write any extra settings files imperatively though. You can generate the extra files however you want. The way I am using this is to generate an extra settings file that has the `datacenter` and `region` configuration values set according to GCE instance metadata pulled using the metadata server. I generate that file by adding `ExecStartPre = "+${someScript}";` to the unit configuration.
