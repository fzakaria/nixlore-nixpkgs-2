From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: init at 4.3.1
Date: Wed, 18 Oct 2023 11:27:27 +0000
Message-ID: <259785.rc1363705186@nixpkgs.nixlore.dev>
In-Reply-To: <259785.patch.d42c54bbb73b@nixpkgs.nixlore.dev>
References: <259785@nixpkgs.nixlore.dev> <259785.patch.d42c54bbb73b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259785#discussion_r1363705186
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +pkgs.python311Packages.buildPythonPackage rec {
> +  pname = "Exegol";
> +  version = "4.2.5";
> +  format = "setuptools";
> +  doCheck = false;
> +
> +  propagatedBuildInputs = with pkgs.python311.pkgs; [

```suggestion
{
  fetchPypi,
  lib,
  python3,
}:
python3.pkgs.buildPythonApplication rec {
  pname = "Exegol";
  version = "4.2.5";
  format = "setuptools";
  doCheck = false;

  propagatedBuildInputs = with python3.pkgs; [
```
