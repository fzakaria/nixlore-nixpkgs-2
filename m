From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {wlcs,mir}: Bump to newer versions
Date: Tue, 29 Aug 2023 17:39:52 +0000
Message-ID: <245854.c1697875267@nixpkgs.nixlore.dev>
In-Reply-To: <245854@nixpkgs.nixlore.dev>
References: <245854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245854#issuecomment-1697875267
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[2.15.0](https://github.com/MirServer/mir/releases/tag/v2.15.0) is now out, but:

- bumping to it would break `miriway` until we're on at least https://github.com/Miriway/Miriway/commit/e3a2d6f9ffb97929485971458323be0357c748cd, and bumping `miriway` up to that without at least the versions in this PR doesn't compile because it needs things from 2.14.0 and the preprocessor version check in Miriway doesn't seem to properly catch this?
- https://github.com/MirServer/mir/pull/3008 wants to setup a Python venv environment & use `pip` at build time, which won't work in our build sandbox

@onny, could you find the time to review this so I can continue with further bumps without making this PR explode in scope?
