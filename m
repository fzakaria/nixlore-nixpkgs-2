From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubioath-flutter: init at 6.0.2
Date: Fri, 02 Dec 2022 03:33:17 +0000
Message-ID: <203743.rc1037756447@nixpkgs.nixlore.dev>
In-Reply-To: <203743.rc1035959517@nixpkgs.nixlore.dev>
References: <203743@nixpkgs.nixlore.dev> <203743.rc1035959517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203743#discussion_r1037756447
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +in
> +flutter.mkFlutterApp rec {
> +  pname = "yubioath-flutter";
> +  inherit src version;
> +
> +  passthru.helper = helper;
> +
> +  vendorHash = vendorHashes."${stdenv.system}";

Not really necessary, no? You'll already get the

```
error: Package ‘yubioath-flutter-6.0.2’ in pkgs/applications/misc/yubioath-flutter/default.nix:22 is not supported on ‘aarch64-linux’, refusing to evaluate.

[...]
```

error.

In any case, I've added `aarch64-linux`.
