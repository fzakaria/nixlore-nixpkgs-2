From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix build times
Date: Sat, 04 Sep 2021 17:56:42 +0000
Message-ID: <136696.c913014029@nixpkgs.nixlore.dev>
In-Reply-To: <136696@nixpkgs.nixlore.dev>
References: <136696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136696#issuecomment-913014029
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using strings would be simpler than arrays here.
```bash
local times
times="$(times)"
printf '%s\n' "$times" > .times
echo "build time elapsed:  ${times//$'\n'/ }"
```
(In cases where you need an array, there are builtins for that: `mapfile -t timesArray <<<"$times"` for lines or `read -r -d '' -a timesArray <<<"$times"` for words.)
