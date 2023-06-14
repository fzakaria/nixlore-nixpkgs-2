From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauri-mobile: unstable-2023-04-25 -> unstable-2023-06-06
Date: Wed, 14 Jun 2023 12:53:39 +0000
Message-ID: <231887.rc1229573927@nixpkgs.nixlore.dev>
In-Reply-To: <231887.patch.789be652fb28@nixpkgs.nixlore.dev>
References: <231887@nixpkgs.nixlore.dev> <231887.patch.789be652fb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231887#discussion_r1229573927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/tauri-mobile/default.nix b/pkgs/development/tools/rust/tauri-mobile/default.nix
> @@ -12,37 +12,39 @@
> [...]
> -    done
> +  preFixup = ''
> +    wrapProgram $out/bin/cargo-mobile \
> +      --set CARGO_HOME "$out/share"
> +    wrapProgram $out/bin/cargo-apple \
> +      --set CARGO_HOME "$out/share"
> +    wrapProgram $out/bin/cargo-android \
> +      --set CARGO_HOME "$out/share"

```suggestion
   for bin in $out/bin/cargo-*; do
      wrapProgram $bin \
        --set CARGO_HOME "$out/share"
    done
```
