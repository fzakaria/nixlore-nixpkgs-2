From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rfcat: init at 1.9.5
Date: Wed, 03 Mar 2021 14:21:25 +0000
Message-ID: <114914.rc586455929@nixpkgs.nixlore.dev>
In-Reply-To: <114914.rc586406454@nixpkgs.nixlore.dev>
References: <114914@nixpkgs.nixlore.dev> <114914.rc586406454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114914#discussion_r586455929
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfcat/default.nix b/pkgs/development/python-modules/rfcat/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    numpy
> +    pyserial
> +    pyusb
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} tests/*.py
> +  '';

Done. For Darwin, do you think I should include IOKit as well (since we added udev for Linux)? I was looking at other Python packages that rely on physical USB access but am not sure it is standard.
