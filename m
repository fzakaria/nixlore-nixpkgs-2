From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: python3 should be nativeBuildInputs (cross fix)
Date: Sat, 29 Oct 2022 17:55:29 +0000
Message-ID: <198502.c1295918497@nixpkgs.nixlore.dev>
In-Reply-To: <198502@nixpkgs.nixlore.dev>
References: <198502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198502#issuecomment-1295918497
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, having looked at this again (I wrote this PR initially yesterday evening...) I'm reasonably convinced that this is currently fine when used as a nativeBuildInputs dependency of another package, which should be the common case.

It however doesn't cross-build itself because its meson build file is looking for a host python3 install when really I think it should be looking for a target python3 install? This is more involved to fix and not necessary to unblock dependents of this package so I'll just close this for now until someone really wants to use this as a leaf package on a cross-built system, probably never :-) Sorry for the noise.
