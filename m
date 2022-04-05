From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Package.mergedb: init at 0.1.1
Date: Tue, 05 Apr 2022 20:39:31 +0000
Message-ID: <167236.rc843243223@nixpkgs.nixlore.dev>
In-Reply-To: <167236.patch.f0b94551bc08@nixpkgs.nixlore.dev>
References: <167236@nixpkgs.nixlore.dev> <167236.patch.f0b94551bc08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167236#discussion_r843243223
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mergedb/default.nix b/pkgs/development/python-modules/mergedb/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +python3Packages.buildPythonPackage {
> +  inherit pname version;
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "2034c18dca23456c5b166b63d94300bcd8ec9f386e6cd639c2f66e141c0313f9";
> +  };
> +
> +  nativeBuildInputs = [ git python3Packages.setuptools ];

`git` is not used.

```suggestion
  nativeBuildInputs = [
    setuptools-scm
  ];

```
