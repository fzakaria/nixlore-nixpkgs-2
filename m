From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vyper: relax semantic-version dependency
Date: Tue, 10 May 2022 20:27:49 +0000
Message-ID: <172350.rc869652831@nixpkgs.nixlore.dev>
In-Reply-To: <172350.rc869645889@nixpkgs.nixlore.dev>
References: <172350@nixpkgs.nixlore.dev> <172350.rc869645889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172350#discussion_r869652831
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
> @@ -10,8 +10,18 @@ let
> [...]
> +  semantic-version-285 = semantic-version.overridePythonAttrs (old: rec {
> +    pname = "semantic_version";
> +    version = "2.8.5";
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "d2cb2de0558762934679b9a104e82eca7af448c9f4974d1f3eeccff651df8a54";
> +    };
> +  });

>  I don't feel like modifying the requirements through a replacement to match the current version of semantic-tools would be recommended if I don't know how it works (can be prone to breaking the package).

Sadly this is the best solution we have. We can't afford to have two different Python dependencies with the same name inside a Python environment.

Also, this bump looks like very minor. It is unlikely to cause any issues.
