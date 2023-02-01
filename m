From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _moveLib64 error: rmdir: failed to remove $out/lib64: Directory not empty
Date: Wed, 01 Feb 2023 13:43:01 +0000
Message-ID: <213843.c1412080546@nixpkgs.nixlore.dev>
In-Reply-To: <213843@nixpkgs.nixlore.dev>
References: <213843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213843#issuecomment-1412080546
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At $dayjob I hit this and implemented an alternative `_moveLib64()` with `rsync`, but I figured I couldn't submit upstream because we don't want to bring `rsync` as dependency. (Or?) The problem only came up when people were mixing `$CMAKE_INSTALL_LIBDIR` and hardcoding `lib`, which doesn't happen much in open source code, which was another reason for not trying to push a fix to nixpkgs.
