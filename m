From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Wed, 28 Apr 2021 18:42:06 +0000
Message-ID: <121061.rc622445346@nixpkgs.nixlore.dev>
In-Reply-To: <121061@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r622445346
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, python3Packages, fetchFromGitHub, awscli }:
> +
> +with python3Packages;
> +
> +buildPythonApplication rec {

This is a often used pattern for Python application (at least recently but there are others):

```bash
{ lib
, fetchFromGitHub
, python3
}:

python3.pkgs.buildPythonApplication rec {
  pname = "xyz";
  version = "5.0.0";
  disabled = python3.pythonOlder "3.6";
[...]
  propagatedBuildInputs = with python3.pkgs; [
    beautifulsoup4
  ];
```
