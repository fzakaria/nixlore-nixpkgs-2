From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxlr-utility: init at 0.12.6 (fixes #243701)
Date: Sat, 19 Aug 2023 10:36:23 +0000
Message-ID: <249860.rc1299169459@nixpkgs.nixlore.dev>
In-Reply-To: <249860.patch.a9365b9c098a@nixpkgs.nixlore.dev>
References: <249860@nixpkgs.nixlore.dev> <249860.patch.a9365b9c098a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249860#discussion_r1299169459
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/goxlr-utility/default.nix b/pkgs/tools/audio/goxlr-utility/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    install -Dm644 "README.md" "$out/share/doc/${pname}/README.md"
> +    install -Dm644 "LICENSE" "$out/share/licenses/${pname}/LICENSE"
> +    install -Dm644 "LICENSE-3RD-PARTY" "$out/share/licenses/${pname}/LICENSE-3RD-PARTY"
> +
> +    mkdir -p $out/completions/
> +    find target -name 'goxlr-*.bash' -exec cp "{}" $out/completions/  \;
> +    find target -name 'goxlr-*.fish' -exec cp "{}" $out/completions/  \;
> +    find target -name '_goxlr-*' -exec cp "{}" $out/completions/  \;

Why not use `installShellCompletion` to all of these files?
