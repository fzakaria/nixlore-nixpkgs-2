From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roon-{bridge,server}: use stable src urls
Date: Tue, 28 Sep 2021 19:04:34 +0000
Message-ID: <139664.rc717881744@nixpkgs.nixlore.dev>
In-Reply-To: <139664.rc717865082@nixpkgs.nixlore.dev>
References: <139664@nixpkgs.nixlore.dev> <139664.rc717865082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139664#discussion_r717881744
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -9,18 +9,19 @@
> [...]
> -    sha256 = "sha256-SeMSC7K6DV7rVr1w/SqMnLvipoWbypS/gJnSZmpfXZk=";
> -  };
> +  src =
> +    let
> +      urlVersion = builtins.replaceStrings [ "." "-" ] [ "00" "00" ] version;
> +    in
> +    fetchurl {
> +      url = "http://download.roonlabs.com/builds/RoonServer_linuxx64_${urlVersion}.tar.bz2";

I maintain this alone, I'll keep my style preferences.
