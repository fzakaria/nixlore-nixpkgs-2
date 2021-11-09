From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive cannot import videos anymore (missing libavformat)
Date: Tue, 09 Nov 2021 14:52:42 +0000
Message-ID: <138283.c964224722@nixpkgs.nixlore.dev>
In-Reply-To: <138283@nixpkgs.nixlore.dev>
References: <138283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138283#issuecomment-964224722
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build error can be fixed with this workaround:

```
      kdenlive.override {
        mlt = mlt-qt5.override {
          ffmpeg = ffmpeg-full;
        };
      }
```

Reason: `mlt-qt5`was maintained a bit more and is on 7.0.1.

But then I run into https://github.com/NixOS/nixpkgs/issues/145198.
