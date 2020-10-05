From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skidl: init at unstable-2020-09-15
Date: Mon, 05 Oct 2020 21:44:18 +0000
Message-ID: <99634.rc499889462@nixpkgs.nixlore.dev>
In-Reply-To: <99634.patch.fbb28d76ace9@nixpkgs.nixlore.dev>
References: <99634@nixpkgs.nixlore.dev> <99634.patch.fbb28d76ace9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99634#discussion_r499889462
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cffi
> +  ];
> +
> +  # Checks require availability of the kicad symbol libraries.
> +  doCheck = false;
> +  pythonImportsCheck = [ "skidl" ];
> +
> +  meta = with stdenv.lib; {

preference to avoid stdenv when possible
```suggestion
  meta = with lib; {
```
