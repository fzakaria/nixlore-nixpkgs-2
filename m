From: "dnadlinger" <dnadlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt-5 should not depend on llvmPackages_5 (?)
Date: Thu, 23 Dec 2021 12:59:33 +0000
Message-ID: <151874.c1000287231@nixpkgs.nixlore.dev>
In-Reply-To: <151874@nixpkgs.nixlore.dev>
References: <151874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151874#issuecomment-1000287231
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that's because for some reason qmake (?) also passes x86_64 as architecture on the clang command line, which of course makes the CPU specification invalid. I think the ancient llvmPackages dependency is a (small) issue regardless – unless there is a good reason to pull in the old version, of course.
