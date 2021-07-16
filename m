From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Fri, 16 Jul 2021 13:27:33 +0000
Message-ID: <130248.rc671253760@nixpkgs.nixlore.dev>
In-Reply-To: <130248.rc671249624@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.rc671249624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r671253760
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -1,69 +1,138 @@
> [...]
>      description = "Cross-platform tools for Matroska";
> -    homepage    = "http://www.bunkus.org/videotools/mkvtoolnix/";
> -    license     = licenses.gpl2Only;
> +    homepage = "https://mkvtoolnix.download/";
> +    license = licenses.gpl2Only;
>      maintainers = with maintainers; [ codyopel rnhmjoj ];
> -    platforms   = platforms.linux
> +    platforms = platforms.linux

The build for the GUI passes as well on darwin but when I try to start the app afterwards with
`./result/bin/mkvtoolnix-gui` I get the output
```
startNextAutoJob numRunning 0 toStart QVector()
cleanupAtEndOfQueue
Creating checker
```
but the app does not start and just hangs on my sidebar:
![sidebar](https://user-images.githubusercontent.com/16036882/125955308-54774da5-541f-4d4e-8fec-897f3954afed.png)

I rarely use gui apps with Nixpkgs. Do I need to do something else to run gui apps on darwin?
