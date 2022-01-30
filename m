From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Sun, 30 Jan 2022 00:05:18 +0000
Message-ID: <152113.rc795106466@nixpkgs.nixlore.dev>
In-Reply-To: <152113.rc790588465@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev> <152113.rc790588465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#discussion_r795106466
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

Investigation says that the DaVinci Resolve binary changes directory to `..` of its own directory, which it would normally expect to be something like `/opt/davinci-resolve/`, but intuitively I feel like since we're already using buildFHSUserEnv *something* ought to be possible?
