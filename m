From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar fonts broken by #97146
Date: Wed, 09 Sep 2020 19:32:59 +0000
Message-ID: <97585.c689771963@nixpkgs.nixlore.dev>
In-Reply-To: <97585@nixpkgs.nixlore.dev>
References: <97585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97585#issuecomment-689771963
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved the issue by just using waybar from a custom fork of 20.03, which uses latest version of waybar(https://github.com/rvolosatovs/nixpkgs/tree/dc28f1d2d1cd19151d99bbc873a0dcf459b08a29). 
FTR, this is the list of all packages from unstable I use on top of 20.03 https://github.com/rvolosatovs/infrastructure/blob/4973d900dc29d931f7f873207293de79a21869c6/nixpkgs/overlays.nix#L9-L219

> Can you try the workaround from [#94073 (comment)](https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-668775738)?
> `nix run -f https://github.com/NixOS/nixpkgs/archive/5717d9d2f7ca0662291910c52f1d7b95b568fec2.tar.gz fontconfig -c fc-cache -f`
> 
> #94073 cc @jtojnar

Unfortunately it does not help, but that also makes sense because I'm on 20.03, so the "old" font cache is already there and more likely the issue is that waybar from unstable needs "new" font cache
