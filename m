From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.publicsuffix2: restore original version number
Date: Tue, 16 May 2023 12:05:35 +0000
Message-ID: <231610.rc1195061685@nixpkgs.nixlore.dev>
In-Reply-To: <231610.patch.df4ba5f55f52@nixpkgs.nixlore.dev>
References: <231610@nixpkgs.nixlore.dev> <231610.patch.df4ba5f55f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231610#discussion_r1195061685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/publicsuffix2/default.nix b/pkgs/development/python-modules/publicsuffix2/default.nix
> @@ -1,13 +1,15 @@
> [...]
> -buildPythonPackage rec {
> +let
> +  tagVersion = "2.2019-12-21";
> +in
> +buildPythonPackage {
>    pname = "publicsuffix2";
> -  version = "2.2019-12-21";
> +  version = lib.replaceStrings ["-"] [""] tagVersion;

```suggestion
  # tags have dashes, while the library version does not
  # see https://github.com/nexB/python-publicsuffix2/issues/12
  version = lib.replaceStrings ["-"] [""] tagVersion;
```
