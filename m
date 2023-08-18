From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.ffmpeg_5
Date: Fri, 18 Aug 2023 07:10:15 +0000
Message-ID: <231024.c1683456714@nixpkgs.nixlore.dev>
In-Reply-To: <231024@nixpkgs.nixlore.dev>
References: <231024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231024#issuecomment-1683456714
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced with `github:nixos/nixpkgs/master#pkgsi686Linux.ffmpeg_5`.

The test log shows the issue being with time being impure:

```
--- ./tests/ref/vsynth/vsynth2-rv10     1970-01-01 00:00:01.000000000 +0000
+++ tests/data/fate/vsynth2-rv10        2023-05-10 06:38:15.750381772 +0000
```

If you just want steam to work, disabling this test (or just the whole `checkPhase`) may be the path of least resistance.

A proper fix would be to root cause why i686 fails this test while x64 (presumably) does not.
