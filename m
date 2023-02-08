From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mistune: 2.0.4 -> 2.0.5
Date: Wed, 08 Feb 2023 02:29:37 +0000
Message-ID: <215225.rc1099578344@nixpkgs.nixlore.dev>
In-Reply-To: <215225.patch.be8f8ef7925f@nixpkgs.nixlore.dev>
References: <215225@nixpkgs.nixlore.dev> <215225.patch.be8f8ef7925f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215225#discussion_r1099578344
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
> @@ -27,6 +27,7 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "mistune" ];
>  
>    meta = with lib; {
> +    changelog = "https://github.com/lepture/mistune/blob/${src.rev}/docs/changes.rst";

```suggestion
    changelog = "https://github.com/lepture/mistune/blob/v${version}/docs/changes.rst";
```

There is no `src.rev`, since you are using fetchPypi.
