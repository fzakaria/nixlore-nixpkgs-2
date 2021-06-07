From: "c0d33p" <c0d33p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gns3-server: modified py-cpuinfo condition to >=
Date: Mon, 07 Jun 2021 09:17:33 +0000
Message-ID: <126008.rc646412813@nixpkgs.nixlore.dev>
In-Reply-To: <126008.rc646190526@nixpkgs.nixlore.dev>
References: <126008@nixpkgs.nixlore.dev> <126008.rc646190526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126008#discussion_r646412813
X-GitHub-Login: c0d33p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
> @@ -24,7 +24,8 @@ in python.pkgs.buildPythonPackage {
>  
>    postPatch = ''
>      substituteInPlace requirements.txt \
> -      --replace "aiohttp==3.6.2" "aiohttp>=3.6.2"
> +      --replace "aiohttp==3.6.2" "aiohttp>=3.6.2" \
> +      --replace "py-cpuinfo==7.0.0" "py-cpuinfo>=7.0.0"

Hi, I have added line:
```# postPatch replacements should be removed on the release.```

does it look correct now?
I could not find any style guide for comments in nixpkgs
