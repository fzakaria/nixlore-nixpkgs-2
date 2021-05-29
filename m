From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.boost-histogram: init at 1.0.2
Date: Sat, 29 May 2021 05:35:21 +0000
Message-ID: <124842.rc641893562@nixpkgs.nixlore.dev>
In-Reply-To: <124842.patch.4154e64406ba@nixpkgs.nixlore.dev>
References: <124842@nixpkgs.nixlore.dev> <124842.patch.4154e64406ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124842#discussion_r641893562
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boost-histogram/default.nix b/pkgs/development/python-modules/boost-histogram/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  checkInputs = [ pytestCheckHook pytest-benchmark ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for the C++14 Boost::Histogram library";
> +    homepage = "https://github.com/scikit-hep/boost-histogram";
> +    license = lib.licenses.bsd3;
> +    platforms = platforms.unix;
> +    maintainers = with lib.maintainers; [ veprbl ];

you have `with lib;` at the meta scope
```suggestion
    license = licenses.bsd3;
    platforms = platforms.unix;
    maintainers = with maintainers; [ veprbl ];
```
