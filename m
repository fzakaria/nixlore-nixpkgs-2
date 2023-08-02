From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Wed, 02 Aug 2023 15:53:48 +0000
Message-ID: <246489.rc1282106126@nixpkgs.nixlore.dev>
In-Reply-To: <246489.rc1280525426@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.rc1280525426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1282106126
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    pyyaml
> +    regex
> +  ];
> +
> +  pythonImportsCheck = [ "txtai" ];
> +
> +  # some tests hang forever
> +  doCheck = false;

The files for the tests have an unusual name, and pytest cannot recognize them.
Looking at the unittest logs, more than half of the tests fail because they try to access huggingface.co.
