From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sun, 24 Jan 2021 03:34:17 +0000
Message-ID: <110620.rc563231529@nixpkgs.nixlore.dev>
In-Reply-To: <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev> <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563231529
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hindsight/default.nix b/pkgs/development/tools/hindsight/default.nix
> @@ -0,0 +1,70 @@
> +{ lib, pythonPackages, fetchFromGitHub, nodejs, nodePackages }:
> +
> +with pythonPackages;
> +
> +buildPythonApplication rec {

```suggestion
{ lib, python3, fetchFromGitHub, nodejs, nodePackages }:

with python3.pkgs;

buildPythonApplication rec {
```

easier to track what is in the namespace if you only import other top-level attrs
