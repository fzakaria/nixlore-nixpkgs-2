From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: fix platforms
Date: Thu, 10 Aug 2023 20:16:15 +0000
Message-ID: <248380.rc1290635173@nixpkgs.nixlore.dev>
In-Reply-To: <248380.patch.192a418636cc@nixpkgs.nixlore.dev>
References: <248380@nixpkgs.nixlore.dev> <248380.patch.192a418636cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248380#discussion_r1290635173
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -230,6 +230,6 @@ buildFHSEnv {
>      homepage = "https://www.blackmagicdesign.com/products/davinciresolve";
>      license = licenses.unfree;
>      maintainers = with maintainers; [ jshcmpbll ];
> -    platforms = platforms.linux;
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    sourceProvenance = sourceTypes.binaryNativeCode
```

Might as well add this if we're checking
