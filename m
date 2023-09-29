From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move Nimble out of Nim compiler wrapper
Date: Fri, 29 Sep 2023 20:11:38 +0000
Message-ID: <258093.rc1341756660@nixpkgs.nixlore.dev>
In-Reply-To: <258093.patch.8da9607a8b73@nixpkgs.nixlore.dev>
References: <258093@nixpkgs.nixlore.dev> <258093.patch.8da9607a8b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258093#discussion_r1341756660
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/nimble/default.nix b/pkgs/development/nim-packages/nimble/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-8b5yKvEl7c7wA/8cpdaN2CSvawQJzuRce6mULj3z/mI=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  doCheck = false; # it works on their machine
> +
> +  wrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ nim ]}" ];

not needed since args are already in postInstall
