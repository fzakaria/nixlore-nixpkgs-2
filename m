From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sanic: 21.3.2 -> 21.3.4; fix tests
Date: Thu, 29 Apr 2021 19:03:38 +0000
Message-ID: <120881.rc623316147@nixpkgs.nixlore.dev>
In-Reply-To: <120881.rc623239660@nixpkgs.nixlore.dev>
References: <120881@nixpkgs.nixlore.dev> <120881.rc623239660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120881#discussion_r623316147
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7185,9 +7185,22 @@ in {
> [...]
> +    sanic-routing = self.sanic-routing.overridePythonAttrs (oldAttrs: {
> +      doCheck = false;
> +    });
> +    sanic-testing = self.sanic-testing.overridePythonAttrs (oldAttrs: {
> +      doCheck = false;
> +      dontUsePythonImportsCheck = true;
> +    });
> +  };

If I got this right, it'd the last option I proposed: 1) build `sanic-routing` and `sanic-testing` without tests; 2) use those as input to an intermediate `sanic`; 3) use it to build `sanic-routing` and `sanic-testing` with tests; and 4) use those as inputs to the final `sanic`.

And the lines you highlighted go into the overrides for `sanic-routing` and `sanic-testing`, leaving the top-level `sanic` with no overrides.
