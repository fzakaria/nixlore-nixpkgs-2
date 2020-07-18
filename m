From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvc4: 1.6 -> 1.8
Date: Sat, 18 Jul 2020 09:18:19 +0000
Message-ID: <93375.rc456770062@nixpkgs.nixlore.dev>
In-Reply-To: <93375.patch.424936ed33a8@nixpkgs.nixlore.dev>
References: <93375@nixpkgs.nixlore.dev> <93375.patch.424936ed33a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93375#discussion_r456770062
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cvc4/default.nix b/pkgs/applications/science/logic/cvc4/default.nix
> @@ -30,6 +31,10 @@ stdenv.mkDerivation rec {
>    preConfigure = ''
>      patchShebangs ./src/
>    '';
> +  cmakeFlags = ''
> +  -DCMAKE_BUILD_TYPE=Production
> +  '';

```suggestion
  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=Production"
  ];
```
