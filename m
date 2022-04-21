From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mg,oed,oksh: fix cross-compilation
Date: Thu, 21 Apr 2022 06:21:51 +0000
Message-ID: <169428.c1104761318@nixpkgs.nixlore.dev>
In-Reply-To: <169428@nixpkgs.nixlore.dev>
References: <169428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169428#issuecomment-1104761318
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That configure script does feature detection on 'CC' and then goes on to use that same 'CC' in the makefile (it's a custom config script). Maaaybe it would work to set CC differently before (during config) and after (during build), but it's never totally correct regardless. Since we probably use the same-ish compiler the feature detection will generally be correct enough though.
