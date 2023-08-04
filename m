From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Fri, 04 Aug 2023 01:10:04 +0000
Message-ID: <243242.rc1283871390@nixpkgs.nixlore.dev>
In-Reply-To: <243242.patch.5a638b0cbd67@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.patch.5a638b0cbd67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1283871390
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/systemd/default.nix b/pkgs/development/python-modules/systemd/default.nix
> @@ -36,7 +36,9 @@ buildPythonPackage rec {
>      export NIX_REDIRECTS=/etc/machine-id=$(realpath machine-id) \
>      LD_PRELOAD=${libredirect}/lib/libredirect.so
>  
> -    pytest $out/${python.sitePackages}/systemd
> +    # Those tests assume /etc/machine-id to be available
> +    # But our redirection technique does not work apparently

Should we figure out why?
