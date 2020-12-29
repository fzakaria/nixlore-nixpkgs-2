From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: init at unstable-2020-12-28
Date: Tue, 29 Dec 2020 15:52:15 +0000
Message-ID: <107878.rc549754652@nixpkgs.nixlore.dev>
In-Reply-To: <107878.patch.9a7a6d99fa91@nixpkgs.nixlore.dev>
References: <107878@nixpkgs.nixlore.dev> <107878.patch.9a7a6d99fa91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107878#discussion_r549754652
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # - vulkan graphics backend (OpenGL works).
> +  # - default sound backend (cubeb) does not work, but SDL does.
> +  meta = with lib; {
> +    description =
> +      "PlayStation 1 emulator focusing on playability, speed and long-term maintainability";
> +    homepage = "https://github.com/stenzek/duckstation";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

This does not build on macOS at the moment (fails to find vulkan headers).

```suggestion
    platforms = platforms.linux;
```
