From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Do not merge] autoconfCache: new hook
Date: Tue, 10 May 2022 22:06:51 +0000
Message-ID: <172395.c1122935531@nixpkgs.nixlore.dev>
In-Reply-To: <172395@nixpkgs.nixlore.dev>
References: <172395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395#issuecomment-1122935531
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: If I skip dependency on gnulib, and just use standard checks, I will end up with 157 cached variables, that save one or two seconds (tested on `hello` and `mmh`).

If I keep gnulib, but only set ac_* variables (1k+ of them), performance downgrades.
Essentially, you get big win only if cache is tailored for specific ./configure script, and price of cache miss is big.

Thoughts?
