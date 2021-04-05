From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nats-python: init at 0.8.0, python3Packages.asyncio-nats-client: init at 0.11.4
Date: Mon, 05 Apr 2021 15:34:36 +0000
Message-ID: <118584.rc607155811@nixpkgs.nixlore.dev>
In-Reply-To: <118584.patch.c8b27b818f41@nixpkgs.nixlore.dev>
References: <118584@nixpkgs.nixlore.dev> <118584.patch.c8b27b818f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118584#discussion_r607155811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncio-nats-client/default.nix b/pkgs/development/python-modules/asyncio-nats-client/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace "--cov=nats --cov-report html" ""
> +  '';
> +
> +  disabledTests = [
> +    # RuntimeError: Event loop is closed

That is a new warning in pytest 6.2.2.
