From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: unstable-2022-07-19 -> unstable-2023-03-31
Date: Sun, 30 Apr 2023 15:07:18 +0000
Message-ID: <224312.c1529046379@nixpkgs.nixlore.dev>
In-Reply-To: <224312@nixpkgs.nixlore.dev>
References: <224312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224312#issuecomment-1529046379
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting it, the  https://github.com/NixOS/nixpkgs/commit/1d5e5ca56d1f6019b8a7dcc5b66a78e767e5276 commit in `or-tools` by @lopsided98 seemed to have triggered the situation that  `openroad` can't compile anymore.

The `or-tools` patch [does add the `"dev"`](https://github.com/NixOS/nixpkgs/commit/1d5e5ca56d1f6019b8a7dcc5b66a78e767e5276#diff-29ffd11014d6161462d6c1b0657375d9058b7230cc73da6d27b38f710f5b792eR112) output, so now library and includes are separated and possibly confuses CMake searching for the components.

Maybe with this info you're able get openroad to compile again ?
