From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Sun, 27 Dec 2020 22:30:24 +0000
Message-ID: <102512.rc549171743@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r549171743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/blackmagic-desktop-video/default.nix b/pkgs/tools/video/blackmagic-desktop-video/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = requireFile {
> +    name = "Blackmagic_Desktop_Video_Linux_11.6.tar.gz";
> +    url = "https://www.blackmagicdesign.com/support/download/d399ada95c2b49ffad3031bda413acb5/Linux";
> +    sha256 = "0qwm1b3gy0k7j1bimkxwwr77g8hrsybs9jp90b46kzcy06mcp380";
> +  };
> +
> +  setSourceRoot = ''
> +    tar xf Blackmagic_Desktop_Video_Linux_11.6/other/x86_64/desktopvideo-11.6a26-x86_64.tar.gz

```suggestion
    tar xf Blackmagic_Desktop_Video_Linux_${version}/other/x86_64/desktopvideo-${version}-x86_64.tar.gz
```
