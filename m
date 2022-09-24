From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chrome does not use hardware acceleration
Date: Sat, 24 Sep 2022 01:46:37 +0000
Message-ID: <192599.c1256830804@nixpkgs.nixlore.dev>
In-Reply-To: <192599@nixpkgs.nixlore.dev>
References: <192599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192599#issuecomment-1256830804
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this:
```
(google-chrome.override {
      commandLineArgs = [
        "--ozone-platform=wayland"
        "--enable-features=VaapiVideoDecoder"
        "--use-gl=egl"
      ];
    })
```
