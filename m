From: "scop" <scop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Tue, 29 Dec 2020 10:15:00 +0000
Message-ID: <107768.c752023203@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-752023203
X-GitHub-Login: scop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * `TestTime` - I don't know why does this fail. This one is weird...

If the build env does not have any commands starting with `set` in `$PATH` or as a function, that'd explain it. TBH I have no idea why we'd use `set` as the prefix to look for, things like `sh`, `bash` or even `time` sound like something that would be more likely available (although we may want to not use `time` here as it could make sense to filter `time` out if completing a command for `time`, ditto for other similar, but that's something to look for later). Maybe better to use one of our functions as the canary, they're guaranteed to be available, no matter what's in `$PATH`.
