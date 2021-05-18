From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: migrate away from ffmpeg_3
Date: Tue, 18 May 2021 16:16:48 +0000
Message-ID: <120705.c843316773@nixpkgs.nixlore.dev>
In-Reply-To: <120705@nixpkgs.nixlore.dev>
References: <120705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120705#issuecomment-843316773
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is in the mega sdk so MEGASync might be affected. Looks like @michojel is the maintainer, can you check if this is the case? ffmpeg 4.4 is available on `staging-next`.

It does fail on staging-next against ffmpeg 4.4:
```
mega/src/gfx/qt.cpp:1218:18: error: 'AVStream' {aka 'struct AVStream'} has no member named 'skip_to_keyframe'
 1218 |     videoStream->skip_to_keyframe = true;
      |                  ^~~~~~~~~~~~~~~~
```

I don't have time to work on a patch until next week. But since ffmpeg is optional, shall I temporarily remove the dependency?

Update: addressed in #123620
