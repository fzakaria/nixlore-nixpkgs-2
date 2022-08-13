From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: add nss to LD_LIBRARY_PATH
Date: Sat, 13 Aug 2022 21:50:50 +0000
Message-ID: <182069.c1214227284@nixpkgs.nixlore.dev>
In-Reply-To: <182069@nixpkgs.nixlore.dev>
References: <182069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182069#issuecomment-1214227284
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it doesn't work because it won't detect that a library might be loaded by `dlopen()`.  *Manually* patchelfing (additionally) should work.  Maybe if you avoid some step where it automatically strips "unreferenced" ones.
