From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: fix runtime error and bump to 2020.1225.0
Date: Fri, 25 Dec 2020 15:17:12 +0000
Message-ID: <106377.c751261930@nixpkgs.nixlore.dev>
In-Reply-To: <106377@nixpkgs.nixlore.dev>
References: <106377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106377#issuecomment-751261930
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally make it work by default by pressing `Control-Alt-R`. (Switch raw input, though it is not implemented on Linux and has no effect) I believe it's some setting errors during version bumping but unfortunately I doesn't backup the "error setting" and don't know what's happening here.

I checked the working setting of `~/.local/share/osu/framework.ini` and the only line which maybe related is the one below. Hope it can help people who run into the same issue.
```
IgnoredInputHandlers = OsuTKRawMouseHandler
```

I reverted the flag `--tk` and now it uses default SDL.
