From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgourou: init at 0.8.1
Date: Wed, 22 Mar 2023 21:03:32 +0000
Message-ID: <222537.rc1145406251@nixpkgs.nixlore.dev>
In-Reply-To: <222537.patch.4e637df751af@nixpkgs.nixlore.dev>
References: <222537@nixpkgs.nixlore.dev> <222537.patch.4e637df751af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222537#discussion_r1145406251
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgourou/default.nix b/pkgs/development/libraries/libgourou/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    runHook preInstall
> +    install -Dt $out/include include/libgourou*.h
> +    install -Dt $out/lib libgourou.so
> +    install -Dt $out/lib libgourou.so.${version}
> +    install -Dt $out/lib libgourou.a
> +    install -Dt $out/bin utils/acsmdownloader
> +    install -Dt $out/bin utils/adept_{activate,loan_mgt,remove}
> +    install -Dt $out/share/man/man1 utils/man/*.1

```suggestion
    installManPage utils/man/*.1
```

Needs also `installShellFiles` in `nativeBuildInputs`.
