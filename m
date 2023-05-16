From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ios-webkit-debug-proxy: init at 1.9.0
Date: Tue, 16 May 2023 11:49:41 +0000
Message-ID: <232212.rc1195044395@nixpkgs.nixlore.dev>
In-Reply-To: <232212.patch.2529f1cf0a59@nixpkgs.nixlore.dev>
References: <232212@nixpkgs.nixlore.dev> <232212.patch.2529f1cf0a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232212#discussion_r1195044395
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/ios-webkit-debug-proxy/default.nix b/pkgs/development/mobile/ios-webkit-debug-proxy/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      The ios_webkit_debug_proxy (aka iwdp) proxies requests from usbmuxd
> +      daemon over a websocket connection, allowing developers to send commands
> +      to MobileSafari and UIWebViews on real and simulated iOS devices.
> +    '';
> +    homepage = "https://github.com/google/ios-webkit-debug-proxy";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ abustany ];
> +    platforms = with platforms; linux ++ darwin;

Why are you limiting the platforms, do the patches only apply work on linux and darwin?
If so please use a list instead of the `++`
```suggestion
    platforms = with platforms; [ "linux" "darwin" ];
```
