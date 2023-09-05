From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wikitextparser: init at 0.54.0
Date: Tue, 05 Sep 2023 07:49:10 +0000
Message-ID: <253303.rc1315509558@nixpkgs.nixlore.dev>
In-Reply-To: <253303.patch.a391e9469ae9@nixpkgs.nixlore.dev>
References: <253303@nixpkgs.nixlore.dev> <253303.patch.a391e9469ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253303#discussion_r1315509558
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wikitextparser/default.nix b/pkgs/development/python-modules/wikitextparser/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "wikitextparser";
> +  version = "0.54.0";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "5j9";
> +    repo = pname;

```suggestion
    repo = "wikitextparser";
```
Since `src.repo` and `pname` are semantically different, `repo = pname;` is not recommended.
