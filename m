From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Mon, 02 Oct 2023 08:08:02 +0000
Message-ID: <227869.rc1342389734@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.5e3fc68fd4a4@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.5e3fc68fd4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1342389734
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq/default.nix b/pkgs/development/python-modules/dramatiq/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "dramatiq";
> +  version = "1.14.2";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "Bogdanp";
> +    repo = "dramatiq";

```suggestion
{ lib
, stdenv
, buildPythonPackage
, pythonOlder
, fetchFromGitHub
, gevent
, pika
, prometheus-client
, pylibmc
, pytestCheckHook
, redis
, watchdog
, watchdog-gevent
}:

buildPythonPackage rec {
  pname = "dramatiq";
  version = "1.14.2";
  format = "setuptools";
  
  disabled = pythonOlder "3.7";

  src = fetchFromGitHub {
    owner = "Bogdanp";
    repo = "dramatiq";
```
