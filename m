From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix build times
Date: Sun, 05 Sep 2021 01:19:20 +0000
Message-ID: <136696.c913065820@nixpkgs.nixlore.dev>
In-Reply-To: <136696@nixpkgs.nixlore.dev>
References: <136696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136696#issuecomment-913065820
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for this!

What do you think about the following
```
local times
times="$(times)"
printf '%s\n' "$times" > .times
read -r -d '' -a buildTimes <<<"$times"
echo "build time elapsed: user time for the shell               ${buildTimes[0]}"
echo "build time elapsed: system time for the shell             ${buildTimes[1]}"
echo "build time elapsed: user time for all child processes     ${buildTimes[2]}"
echo "build time elapsed: system time for all child processes   ${buildTimes[3]}"
```
That way we get rid of the comment at the same time ?
