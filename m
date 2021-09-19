From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive cannot import videos anymore (missing libavformat)
Date: Sun, 19 Sep 2021 17:54:53 +0000
Message-ID: <138283.c922511973@nixpkgs.nixlore.dev>
In-Reply-To: <138283@nixpkgs.nixlore.dev>
References: <138283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138283#issuecomment-922511973
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's because MLT is built with `ffmpeg` and `kdenlive` is built with `ffmpeg-full`?

Yes, this seems to be the case. At least it's related to this. A workaround is this derivation:

```nix
(kdenlive.override {
        mlt = mlt.override {
          ffmpeg = ffmpeg-full;
        };
      })
```
