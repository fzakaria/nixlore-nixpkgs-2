From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: append $ORIGIN to Runpaths
Date: Fri, 14 Apr 2023 09:33:21 +0000
Message-ID: <226038.c1508229033@nixpkgs.nixlore.dev>
In-Reply-To: <226038@nixpkgs.nixlore.dev>
References: <226038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226038#issuecomment-1508229033
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually came up with a argument for expanding ORIGIN over the night: _if_ we do make a copy of `libnvrtc.so` and it contains `$ORIGIN`, we have to remember to copy `libnvrtc-builtins.so` as well. If we had expanded `$ORIGIN` into the respective absolute path, the copied `.so`'s runpath would've signaled an explicit dependency on "something in the old directory"
