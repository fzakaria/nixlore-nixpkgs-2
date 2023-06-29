From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Thu, 29 Jun 2023 10:53:49 +0000
Message-ID: <239969.rc1246463284@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244919121@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244919121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1246463284
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,140 @@
> [...]
> +    echo "Running meson setup"
> +    mkdir -p build
> +    meson setup \
> +      --cross-file=${crossFile} \
> +      -Dblas=${blasName} \
> +      -Dlapack=${lapackName} \
> +      build
> +  '';

Linking @FRidh's comment regarding the status of updating pip:

https://github.com/NixOS/nixpkgs/issues/227364#issuecomment-1612787304

Considering this pip update seems too far, I think it'd be reasonable to keep things as are - with the comment mentioning the need of a higher pip version.
