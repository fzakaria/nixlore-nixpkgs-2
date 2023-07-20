From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: Fix build on non-Linux
Date: Thu, 20 Jul 2023 17:07:12 +0000
Message-ID: <244371.c1644284728@nixpkgs.nixlore.dev>
In-Reply-To: <244371@nixpkgs.nixlore.dev>
References: <244371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244371#issuecomment-1644284728
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I repro the need for `lib.getOutput`? Both it and just e.g. `.mount` eval okay for me and produce identical drvs.

If you do .mount on a non Linux system it'll fail eval
getOutput will fallback to out so no eval fail.

Though now that I think about it it would be better to put those behind isLinux to not have possibly broken paths, even if they're not used.
nixos is linux only so no need to change there.
