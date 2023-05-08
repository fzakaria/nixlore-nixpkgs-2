From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueberzugpp: init at 2.8.0
Date: Mon, 08 May 2023 16:53:37 +0000
Message-ID: <230692.rc1187666439@nixpkgs.nixlore.dev>
In-Reply-To: <230692.patch.1c73603403c2@nixpkgs.nixlore.dev>
References: <230692@nixpkgs.nixlore.dev> <230692.patch.1c73603403c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230692#discussion_r1187666439
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ueberzugpp/default.nix b/pkgs/tools/graphics/ueberzugpp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Drop in replacement for ueberzug written in C++";
> +    homepage = "https://github.com/jstkdng/ueberzugpp";
> +    license = licenses.gpl3Plus;
> +    mainProgram = "ueberzug";
> +    maintainers = with maintainers; [ aleksana ];

```suggestion
    maintainers = with maintainers; [ aleksana ];
    broken = stdenv.isDarwin && stdenv.isx86_64;
```

Unless someone makes a `darwin.apple_sdk_11_0.cmake`, I guess.
