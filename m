From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Mon, 05 Jul 2021 17:06:44 +0000
Message-ID: <129333.rc664056209@nixpkgs.nixlore.dev>
In-Reply-To: <129333.patch.222cf14d9c3c@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.patch.222cf14d9c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r664056209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-client/default.nix b/pkgs/development/python-modules/proton-client/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  patches = [
> +    (
> +      substituteAll {
> +        src = ./openssl-path.patch;
> +        openssl = openssl.out;
> +        ext = stdenv.hostPlatform.extensions.sharedLibrary;
> +      }
> +    )

```suggestion
    (substituteAll {
      src = ./openssl-path.patch;
      openssl = openssl.out;
      ext = stdenv.hostPlatform.extensions.sharedLibrary;
    })
```
