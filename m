From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.aionotify: init at 0.2.0
Date: Tue, 29 Sep 2020 14:01:49 +0000
Message-ID: <98406.rc496742849@nixpkgs.nixlore.dev>
In-Reply-To: <98406.rc492256414@nixpkgs.nixlore.dev>
References: <98406@nixpkgs.nixlore.dev> <98406.rc492256414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98406#discussion_r496742849
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aionotify/default.nix b/pkgs/development/python-modules/aionotify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "01r5y76j889r1h83vgqgzzspjfr5m4q2gxpr6d2h65di1snh5dv4";
> +  };
> +
> +  disabled = pythonOlder "3.5";
> +
> +  checkInputs = [
> +    asynctest
> +  ];

Makes sense, I was using the wheel from PyPI that doesn't include the tests. Switched to fetch the source code from GitHub, and now the tests works.
