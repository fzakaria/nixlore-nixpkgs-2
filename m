From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nbconvert: include templates in search paths
Date: Sat, 20 Mar 2021 10:03:51 +0000
Message-ID: <116937.rc598091431@nixpkgs.nixlore.dev>
In-Reply-To: <116937.rc597816475@nixpkgs.nixlore.dev>
References: <116937@nixpkgs.nixlore.dev> <116937.rc597816475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116937#discussion_r598091431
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

Thanks, nice to know about `placeholder`! :+1: So, did I now understand correctly that I shouldn't make the change requested by @SuperSandro2000 because it wouldn't work (because `out = placeholder "out"` would use the output path of the patched patch, not the output path of nbconvert)?
