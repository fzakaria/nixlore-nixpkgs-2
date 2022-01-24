From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Mon, 24 Jan 2022 10:11:19 +0000
Message-ID: <152113.rc790588465@nixpkgs.nixlore.dev>
In-Reply-To: <152113.patch.36e9995603c6@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev> <152113.patch.36e9995603c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#discussion_r790588465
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

Is making these directories actually necessary? Most of them seem like something that should typically be writable, which isn't going to be true for our final derivation. Is there a way we can somehow point DaVinci Resolve to a different (writeable) location for these? Are they required for boot if not?

In a completely ideal world I'd like to not see a bunch of "failed to write" errors (and possible degradation of Resolve features) when Resolve expects these to be writeable, even if said errors are ignorable. In a slightly less ideal world I'd prefer to at least not have a bunch of empty directories sitting around in our derivation doing nothing.
