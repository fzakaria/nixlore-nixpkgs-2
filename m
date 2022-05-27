From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Fri, 27 May 2022 15:46:48 +0000
Message-ID: <173794.rc883736801@nixpkgs.nixlore.dev>
In-Reply-To: <173794.rc883615520@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev> <173794.rc883615520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#discussion_r883736801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -23,18 +25,24 @@ mkDerivation {
> [...]
>  
>    ];
>    outputs = [ "out" "dev" ];
> +
> +  postPatch = ''
> +    patchShebangs .
> +  '';
> +

We only want to patch python files right? Are they only in on direcotry? Than we could wildcard that because checking every file can be quite slow.
