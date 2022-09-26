From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.energyflow: init at 1.3.2
Date: Mon, 26 Sep 2022 15:49:25 +0000
Message-ID: <192781.rc980225583@nixpkgs.nixlore.dev>
In-Reply-To: <192781.rc980139338@nixpkgs.nixlore.dev>
References: <192781@nixpkgs.nixlore.dev> <192781.rc980139338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192781#discussion_r980225583
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/energyflow/default.nix b/pkgs/development/python-modules/energyflow/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +  pytestFlagsArray = [
> +    "energyflow/tests"
> +  ];
> +  preCheck = ''
> +    rm energyflow/tests/test_archs.py # requires tensorflow
> +    rm energyflow/tests/test_emd.py # requires "ot"
> +  '';

Seems like people are not so careful when it comes to tensorflow maintenance in nixpkgs. I'd skip on this dependency for now.
