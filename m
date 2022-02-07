From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: switch to ffmpeg_5
Date: Mon, 07 Feb 2022 23:52:17 +0000
Message-ID: <156705.c1032058656@nixpkgs.nixlore.dev>
In-Reply-To: <156705@nixpkgs.nixlore.dev>
References: <156705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156705#issuecomment-1032058656
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I partially reverted this in [4861bef](https://github.com/NixOS/nixpkgs/commit/4861bef3c1c4b31dd0549b5c9d59ee6e8a4e05df)
> 
> In the future, packages which link against ffmpeg should probably be pinned to a major version. It doesn't make sense having broken builds when wanting to increment ffmpeg

Probably for the best. In that case, can I suggest we have a `ffmpeg-cli` package, which is essentially:
```
ffmpeg-cli = ffmpeg-full.override { inherit ffmpeg_5; };
```
so users can always have the latest version of the command line tool? Then tools that only need the CLI (e.g. youtube-dl and navidrome) can just use that.
