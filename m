From: "Sylonin" <Sylonin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Tue, 12 Dec 2023 13:36:59 +0000
Message-ID: <258487.c1852049086@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1852049086
X-GitHub-Login: Sylonin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@buxel hey :) I managed to get it working. you need to add `,env.PATH=/run/wrappers/bin` to the options string and make sure `fuse3` is in `environment.systemPackages`

I got caught out by the logs too, but I noticed an `rclone` zombie process each time I tried to test the mount. turns out that rclone exits with a fatal error complaining about no `fusermount3` but that log message never makes its way to systemd. I found that adding `log-file=/tmp/log.log` to options yields more helpful logs
