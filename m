From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Thu, 17 Aug 2023 11:31:50 +0000
Message-ID: <249297.rc1297090608@nixpkgs.nixlore.dev>
In-Reply-To: <249297.patch.453b604d4b99@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.patch.453b604d4b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1297090608
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    hash = "sha256-H8sBu6+ApquJy/Kr56cYuAuBEz3cDTPh1QutfyzDnG4=";
> +  };
> +
> +  # TODO: The tests depend, among possibly other things, on `cudatoolkit`.
> +  # But Cudatoolkit fails to install.
> +  # preCheck = "export HOME=$TMPDIR";
> +  # nativeCheckInputs = with pkgs; [ which cudatoolkit ];
> +  doCheck = false;

I think I can just keep `doCheck = false` and change the comment to `# tests require a gpu`?
