From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nbconvert: include templates in search paths
Date: Fri, 19 Mar 2021 17:02:45 +0000
Message-ID: <116937.rc597839700@nixpkgs.nixlore.dev>
In-Reply-To: <116937.rc597816475@nixpkgs.nixlore.dev>
References: <116937@nixpkgs.nixlore.dev> <116937.rc597816475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116937#discussion_r597839700
X-GitHub-Login: FRidh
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

`out = placeholder "out";` though the out at the left hand side may be special, so you could use a different var name as well.
