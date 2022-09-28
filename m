From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Wed, 28 Sep 2022 00:05:16 +0000
Message-ID: <177720.c1260197745@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1260197745
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe there is a build hook which can automatically set the SOURCE_DATE_EPOCH according to the source code's timestamp instead of to a fixed value.

Yes

 - https://github.com/NixOS/nixpkgs/blob/bc71a15e46269cafe7f702946ce2ab232d4df448/doc/stdenv/stdenv.chapter.md#set-source-date-epoch-to-latestsh-set-source-date-epoch-to-latestsh

IIRC it'll work fine only when unpacking files as source input. If the files are somehow already unpacked in the Nix store (builtins.fetchGit?) those files will not have the expected modified time.
