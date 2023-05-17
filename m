From: "abustany" <abustany@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ios-webkit-debug-proxy: init at 1.9.0
Date: Wed, 17 May 2023 10:32:11 +0000
Message-ID: <232212.rc1196286002@nixpkgs.nixlore.dev>
In-Reply-To: <232212.rc1195044395@nixpkgs.nixlore.dev>
References: <232212@nixpkgs.nixlore.dev> <232212.rc1195044395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232212#discussion_r1196286002
X-GitHub-Login: abustany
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

hmm very good point, that copy pasted that without thinking much, but as far as I know the code should work on any UNIX platform (assuming the dependencies also do). I removed this line.
