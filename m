From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtree: init at 2.0.0
Date: Sun, 05 Dec 2021 07:27:39 +0000
Message-ID: <148567.rc762521990@nixpkgs.nixlore.dev>
In-Reply-To: <148567.patch.86d00441b0e5@nixpkgs.nixlore.dev>
References: <148567@nixpkgs.nixlore.dev> <148567.patch.86d00441b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148567#discussion_r762521990
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/termcolor/default.nix b/pkgs/development/libraries/termcolor/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cmakeFlags = [ "-DTERMCOLOR_TESTS=ON" ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    ./test_termcolor
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    ./test_termcolor
    runHook postCheck
  '';
```
