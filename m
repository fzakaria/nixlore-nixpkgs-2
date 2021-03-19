From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nbconvert: include templates in search paths
Date: Fri, 19 Mar 2021 17:00:38 +0000
Message-ID: <116937.rc597838265@nixpkgs.nixlore.dev>
In-Reply-To: <116937.rc597816475@nixpkgs.nixlore.dev>
References: <116937@nixpkgs.nixlore.dev> <116937.rc597816475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116937#discussion_r597838265
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -30,6 +31,16 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    ./templates.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteAllInPlace ./nbconvert/exporters/templateexporter.py
> +  '';
> +

I was thinking about that but I just couldn't figure out how to pass `out` that way.. Is it somehow available as a nix variable too, not just environment variable in the shells?
