From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstream: init at 6.3.5
Date: Fri, 04 Mar 2022 13:30:27 +0000
Message-ID: <162743.rc819570365@nixpkgs.nixlore.dev>
In-Reply-To: <162743.rc819472613@nixpkgs.nixlore.dev>
References: <162743@nixpkgs.nixlore.dev> <162743.rc819472613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162743#discussion_r819570365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nfstream/default.nix b/pkgs/development/python-modules/nfstream/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "nfstream";
> +  version = "6.3.5";
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    format = "wheel";

you want something like:
```nix
  postPatch = ''
    substituteInPlace files.. \
      --replace "/usr/local/include/ndpi" "${ndpi}/include/ndpi"
  '';
```
