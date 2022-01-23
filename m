From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Sun, 23 Jan 2022 03:03:03 +0000
Message-ID: <156027.rc790207981@nixpkgs.nixlore.dev>
In-Reply-To: <156027.patch.a43876176fe7@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev> <156027.patch.a43876176fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027#discussion_r790207981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
> @@ -24,7 +25,7 @@ buildPythonPackage rec {
>    pname = "tensorflow-tensorboard";
>    version = "2.6.0";
>    format = "wheel";
> -  disabled = pythonOlder "3.6";
> +  disabled = pythonOlder "3.6" || isPy310;

```suggestion
  disabled = pythonOlder "3.6" || pythonAtLeast "3.10";
```
