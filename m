From: "FabianGD" <FabianGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fprettify: init at 0.3.7
Date: Tue, 17 Aug 2021 14:08:06 +0000
Message-ID: <134423.rc690407689@nixpkgs.nixlore.dev>
In-Reply-To: <134423.rc690362953@nixpkgs.nixlore.dev>
References: <134423@nixpkgs.nixlore.dev> <134423.rc690362953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134423#discussion_r690407689
X-GitHub-Login: FabianGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fprettify/default.nix b/pkgs/development/tools/fprettify/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +    propagatedBuildInputs = with python3Packages; [
> +        configargparse
> +    ];
> +
> +    # The checks use subprocess.py, which fails with a FileNotFoundError
> +    # on Linux. On macOS, it works just fine.
> +    doCheck = false;

This is not necessary anymore, thanks to your fix. :)
