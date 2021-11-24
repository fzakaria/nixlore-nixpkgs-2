From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Rewrite builder in preparation for 0.99
Date: Wed, 24 Nov 2021 13:23:27 +0000
Message-ID: <136921.rc756069876@nixpkgs.nixlore.dev>
In-Reply-To: <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
References: <136921@nixpkgs.nixlore.dev> <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136921#discussion_r756069876
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
> @@ -0,0 +1,207 @@
> [...]
> +  '';
> +
> +  doCheck = false;
> +
> +  # For now, the check phase runs, but should always return 0.  This way the
> +  # logs contain the test failures until all unit tests are fixed.  Then, it
> +  # should return 1 if any test failures have occured.
> +  checkPhase = ''

```suggestion
  # For now, the check phase runs, but should always return 0.  This way the
  # logs contain the test failures until all unit tests are fixed.  Then, it
  # should return 1 if any test failures have occured.
  doCheck = false;
  checkPhase = ''
```
