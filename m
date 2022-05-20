From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf_0_4: init at 0.4.0
Date: Fri, 20 May 2022 00:15:10 +0000
Message-ID: <170927.c1132317308@nixpkgs.nixlore.dev>
In-Reply-To: <170927@nixpkgs.nixlore.dev>
References: <170927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170927#issuecomment-1132317308
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not updating libdwarf?

Because 20181024 and 0.4.0 are not compatible. Users should use `#include <libdwarf.h>` for 20181024 and `#include <libdwarf0/libdwarf.h>` for 0.4.0 .

There is a discussion at https://github.com/davea42/libdwarf-code/issues/51 and the conclusion is that the upstream maintainer will skip 1.x versions and switch back to the `#include <libdwarf.h>` usage in 2.x. That is to say, the `#include <libdwarf0/libdwarf.h>` usage in 0.x version is temporary.
