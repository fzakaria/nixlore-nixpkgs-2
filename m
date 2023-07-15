From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Sat, 15 Jul 2023 16:04:17 +0000
Message-ID: <241951.c1636810096@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1636810096
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have a fix for the nodejs timeout. It’s trying to create a static archive in `postinstall`. On Darwin, it adds a file at a time, which is apparently very slow with `llvm-ar`. The fix is to detect `llvm-ar` and use a response file like it does with GNU ar. I’m building nodejs-slim now to test and confirm that it works. If it does, I’ll open a PR.
