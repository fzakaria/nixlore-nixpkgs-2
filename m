From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Sun, 30 Jan 2022 00:12:53 +0000
Message-ID: <152113.rc795106901@nixpkgs.nixlore.dev>
In-Reply-To: <152113.rc790588465@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev> <152113.rc790588465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#discussion_r795106901
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +
> +        export HOME=$PWD/home
> +        mkdir -p $HOME
> +
> +        mkdir -p $out
> +        appimage-run ./DaVinci_Resolve_${version}_Linux.run -i -y -n -C $out
> +
> +        mkdir -p $out/{configs,DolbyVision,easyDCP,Fairlight,GPUCache,logs,Media,"Resolve Disk Database",.crashreport,.license,.LUT}

After some further poking around, I believe this could be solved by switching to `buildFHSUserEnvBubblewrap` explicitly (it's the default already, but since this would be using one of its args it should be made explicit), then taking advantage of `extraBwrapArgs` to add these directories as binds.

See [`/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix`](https://github.com/NixOS/nixpkgs/blob/bcd452a5544131d486eac0493002d2341b3af022/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix) for more details on usage.
