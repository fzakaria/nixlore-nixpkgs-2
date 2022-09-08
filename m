From: "tavi-vi" <tavi-vi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig: builds for -march=native by default
Date: Thu, 08 Sep 2022 02:55:53 +0000
Message-ID: <185665.c1240156450@nixpkgs.nixlore.dev>
In-Reply-To: <185665@nixpkgs.nixlore.dev>
References: <185665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185665#issuecomment-1240156450
X-GitHub-Login: tavi-vi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, I think `-Dtarget=` should be used, it removes the cpu nondeterminism (zig uses a baseline cpu model when a target is specified) along with potentially architecture and OS nondeterminism when cross compiling. And if nondeterminism is the concern here, some provisions might need to be made to prevent compiling in Debug mode (the default) as only the Release{Fast,Safe,Small} modes are guaranteed to reproducibly build
