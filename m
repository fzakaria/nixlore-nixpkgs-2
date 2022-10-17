From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.0-rc5 -> 6.1-rc1
Date: Mon, 17 Oct 2022 01:11:58 +0000
Message-ID: <196332.c1280130181@nixpkgs.nixlore.dev>
In-Reply-To: <196332@nixpkgs.nixlore.dev>
References: <196332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196332#issuecomment-1280130181
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A very important change is that MGLRU has finally been merged.
MGLRU provides a drastic performance improvement under low memory conditions, should decrease oom kills and amount of thrashing.

Documentation: https://www.kernel.org/doc/html/next/admin-guide/mm/multigen_lru.html

Some benchmarks:
https://www.phoronix.com/news/MGLRU-Reaches-mm-stable
https://www.phoronix.com/news/MGLRU-LPC-2022
https://www.phoronix.com/news/Linux-MGLRU-v9-Promising

We probably (definitely) want to enable this in our kernel builds.
