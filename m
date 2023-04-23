From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ungoogled-chromium,chromium+llvm: use versionhistory.googleapis.com over omahaproxy.appspot.com, fix various update script issues
Date: Sun, 23 Apr 2023 21:05:14 +0000
Message-ID: <225281.rc1174652276@nixpkgs.nixlore.dev>
In-Reply-To: <225281.rc1172973015@nixpkgs.nixlore.dev>
References: <225281@nixpkgs.nixlore.dev> <225281.rc1172973015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225281#discussion_r1174652276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/README.md b/pkgs/applications/networking/browsers/chromium/README.md
> @@ -39,6 +39,16 @@ update `upstream-info.json`. After updates it is important to test at least
> [...]
> +Note: Due to the script downloading many large tarballs it might be
> +necessary to adjust the available tempfs size (it defaults to 10% of the
> +systems memory)
> +
> +```nix
> +services.logind.extraConfig = ''
> +  RuntimeDirectorySize=4G
> +'';

> Whats the difference?

I thought it was the same, but apparently it is not https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/systemd/logind.nix#L100
