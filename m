From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: don't compress by ZSTD on 32-bit
Date: Sat, 03 Apr 2021 14:09:21 +0000
Message-ID: <118386.c812870440@nixpkgs.nixlore.dev>
In-Reply-To: <118386@nixpkgs.nixlore.dev>
References: <118386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118386#issuecomment-812870440
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that by attempting the two cross builds.

Building `linux` on the parent commit 7ed2b59f2 where zstd is always used.  Success with
<pre>
--argstr system x86_64-linux --arg crossSystem '{ config = "i686-unknown-linux-gnu"; }'
</pre>
and that zstd error with
<pre>
--argstr system i686-linux --arg crossSystem '{ config = "x86_64-unknown-linux-gnu"; }'
</pre>
