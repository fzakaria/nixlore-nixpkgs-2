From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkedin-matrix: init at 0.5.1
Date: Sun, 10 Apr 2022 19:14:46 +0000
Message-ID: <134816.rc846829405@nixpkgs.nixlore.dev>
In-Reply-To: <134816.patch.0bf9f386055b@nixpkgs.nixlore.dev>
References: <134816@nixpkgs.nixlore.dev> <134816.patch.0bf9f386055b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134816#discussion_r846829405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linkedin-messaging/default.nix b/pkgs/development/python-modules/linkedin-messaging/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  propagatedBuildInputs = [
> +    aiohttp
> +    beautifulsoup4
> +    dataclasses-json
> +  ];
> +
> +  postPatch = ''
> +    sed -i "/--cov/d" pyproject.toml

Please use substituteInPlace.
