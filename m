From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: --hwdec=nvdec dont work in unstable
Date: Sun, 12 Mar 2023 19:47:09 +0000
Message-ID: <218859.c1465283667@nixpkgs.nixlore.dev>
In-Reply-To: <218859@nixpkgs.nixlore.dev>
References: <218859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218859#issuecomment-1465283667
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i did this in my nixpkgs overlays
```nix
      (self: super: {
        mpv-nvidia = super.wrapMpv pkgs.mpv-unwrapped-nvidia { };
      })

      (self: super: {
        mpv-unwrapped-nvidia = super.mpv-unwrapped.override {
          ffmpeg_5 = super.ffmpeg_5-full;
        };
      })

```
i tried both, mpv-nvidia and mpv-unwrapped-nvidia, i still get error
ffmpeg_5-full is built with cuda support
