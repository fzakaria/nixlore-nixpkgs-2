From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine64Packages.unstable: 8.13 -> 8.14
Date: Sat, 26 Aug 2023 22:58:43 +0000
Message-ID: <251357.c1694518070@nixpkgs.nixlore.dev>
In-Reply-To: <251357@nixpkgs.nixlore.dev>
References: <251357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251357#issuecomment-1694518070
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m working on a fix. Upstream changed some of the logic, so it no longer users property notation in some places, but it causes the patch to fail to apply there. Adapting the patch is easy, but I also need to do a post-processing pass to avoid an implicit pointer to integer conversion that is an error with clang 16 (in preparation for #241692).
