From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: use lld from llvm 16 to link on darwin
Date: Fri, 14 Jul 2023 02:12:25 +0000
Message-ID: <243367.c1635165173@nixpkgs.nixlore.dev>
In-Reply-To: <243367@nixpkgs.nixlore.dev>
References: <243367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243367#issuecomment-1635165173
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping. It’s failing due to two things:
* build2 creates thin archives if it detects you’re using LLVM ar (or GNU ar). Its assume is your linker comes from the same source as `ar` and supports thin archives.
* ld64 does not support thin archives.

I’m digging into this to see if there is a different fix.
