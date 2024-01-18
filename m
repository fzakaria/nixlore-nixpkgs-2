From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Thu, 18 Jan 2024 08:45:12 +0000
Message-ID: <249553.rc1457107222@nixpkgs.nixlore.dev>
In-Reply-To: <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev> <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#discussion_r1457107222
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  patches = [ ./disable-copy.patch ];
> +
> +  postPatch = ''
> +    mkdir -p gpt4all/llmodel_DO_NOT_MODIFY
> +    ln -s ${deps} gpt4all/llmodel_DO_NOT_MODIFY/build
> +  '';
> +
> +  doCheck = false;

Please add a comment why tests are disabled like @doronbehar suggested.
