From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pkg/swiftlint
Date: Thu, 18 Jul 2024 18:00:34 +0000
Message-ID: <250032.rc1683273713@nixpkgs.nixlore.dev>
In-Reply-To: <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
References: <250032@nixpkgs.nixlore.dev> <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250032#discussion_r1683273713
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swiftlint/default.nix b/pkgs/development/tools/swiftlint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    install -m755 -D ./swiftlint-${version}-macos/bin/swiftlint $out/bin/swiftlint
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to enforce Swift style and conventions";
> +    homepage = "https://github.com/realm/SwiftLint";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rhousand ];

Adding `meta.mainProgram` is very helpful, especially for folks wanting to `nix run nixpkgs#swiftlint`:
```suggestion
    maintainers = with maintainers; [ rhousand ];
    mainProgram = "swiftlint";
```
