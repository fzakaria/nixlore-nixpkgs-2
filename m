From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-07-21
Date: Tue, 26 Jul 2022 11:57:27 +0000
Message-ID: <182386.rc929874005@nixpkgs.nixlore.dev>
In-Reply-To: <182386.rc929065721@nixpkgs.nixlore.dev>
References: <182386@nixpkgs.nixlore.dev> <182386.rc929065721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182386#discussion_r929874005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -21,7 +22,16 @@
> [...]
> +  pymongo3 = pymongo.overridePythonAttrs(old: rec {
> +    version = "3.12.3";
> +    src = fetchPypi {
> +      pname = "pymongo";
> +      inherit version;
> +      sha256 = "sha256-ConK3ABipeU2ZN3gQ/bAlxcrjBxfAJRJAJUoL/mZWl8=";
> +    };
> +  });

> it doesn't look like anything in nixpkgs uses both pysaml2 and pymongo at the same time.

but something could use it in the future. Don't we have a hook now that detects it? But I don't think it is perfect.

As long as this never gets propagated it should be fine :tm:
