From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: init at 1.2.2
Date: Sat, 11 Jun 2022 13:00:01 +0000
Message-ID: <171304.rc895024034@nixpkgs.nixlore.dev>
In-Reply-To: <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
References: <171304@nixpkgs.nixlore.dev> <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171304#discussion_r895024034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/warpd/default.nix b/pkgs/applications/accessibility/warpd/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  buildInputs = if waylandBuild then [
> +    wayland
> +    cairo
> +    libxkbcommon
> +  ] else if stdenv.isDarwin then
> +    (with darwin.apple_sdk.frameworks; [ ApplicationServices Cocoa ])

```suggestion
    [ ApplicationServices Cocoa ]
```
