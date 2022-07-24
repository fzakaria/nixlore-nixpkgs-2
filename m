From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lighttpd is missing the directory listing mod
Date: Sun, 24 Jul 2022 18:26:25 +0000
Message-ID: <182663.c1193370268@nixpkgs.nixlore.dev>
In-Reply-To: <182663@nixpkgs.nixlore.dev>
References: <182663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182663#issuecomment-1193370268
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this working last night after a lot of troubleshooting. For future users, `mod_dirlisting` is indeed enabled by default, but you still must configure it to be activated with `extraConfig`:

```
services.lighttpd.extraConfig = ''
    dir-listing.activate = "enable"
''
```

Thanks for the help @bjornfor
