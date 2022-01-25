From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Tue, 25 Jan 2022 20:51:05 +0000
Message-ID: <156188.rc792108634@nixpkgs.nixlore.dev>
In-Reply-To: <156188.rc790328423@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.rc790328423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r792108634
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
> @@ -22,9 +23,16 @@
> [...]
> +  wtforms2 = wtforms.overridePythonAttrs (old: rec {
> +    version = "2.3.3";
> +    src = old.src.override {
> +      inherit version;
> +      sha256 = "81195de0ac94fbc8368abbaf9197b88c4f3ffd6c2719b5bf5fc9da744f3d829c";
> +    };
> +    doCheck = false;
> +  });

> The problem is that the breakages are silent and you notice three weeks later than one package is empty and still behaves like it was installed because a dependency draw in the same package in another version.

I don't understand what you're referring to, can you expand on this scenario? I'm not sure what an "empty" package means. The nixpkgs build is expected to fail if version mismatches occur due to future changes, and of course once `flask-admin` is properly updated then this override would be obviously unneeded and removed. I'm not really aware of python version overrides being uncommon practice in nixpkgs when needed, but the impact of such an override does vary depending on how the dependency is used to be fair.

> Indeed it's technically possible, but it is forbidden in nixpkgs by policy afaik. To make things manageable.

Well that's incredibly unfortunate. A policy that allows merging breakage and then forbids fixing it is a broken policy and kind of the opposite of "manageable". But to be fair, python on nixpkgs is unmanageable to begin with, so what can you do.
