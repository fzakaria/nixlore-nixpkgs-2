From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: fix cross, enable ppc64le
Date: Sun, 04 Oct 2020 04:52:01 +0000
Message-ID: <99511.c703202350@nixpkgs.nixlore.dev>
In-Reply-To: <99511@nixpkgs.nixlore.dev>
References: <99511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99511#issuecomment-703202350
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this now works for cross compiling go packages and cross building the go compiler, but is still very ugly ;)
I suspect the HostTarget/TargetTarget thing is a bit of a hack, to trick go's monolithic bootstrap script into building for the proper host/target. However this is working for me and is very useful since go won't bootstrap natively on ppc64le (not a supported go 1.4 target) so thought I'd share.
