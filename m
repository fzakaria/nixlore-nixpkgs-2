From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Sun, 31 Oct 2021 21:42:50 +0000
Message-ID: <142708.rc739880137@nixpkgs.nixlore.dev>
In-Reply-To: <142708.patch.c3cd0c0a74c8@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.patch.c3cd0c0a74c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r739880137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gaphas/default.nix b/pkgs/development/python-modules/gaphas/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    poetry-core
> +  ];
> +
> +  buildInputs = [ gobject-introspection gtk3 ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
buildPythonPackage rec {
  pname = "gaphas";
  version = "3.1.9";
  disabled = pythonOlder "3.7";

  format = "pyproject";

  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-S6cRsfqXYM4mSVSs2M8fET5ShFClKkGkod2w2y6F2gc=";
  };

  nativeBuildInputs = [
    poetry-core
  ];

  buildInputs = [ gobject-introspection gtk3 ];

  propagatedBuildInputs = [
```
