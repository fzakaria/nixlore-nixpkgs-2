From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: fix build
Date: Fri, 25 Aug 2023 07:07:06 +0000
Message-ID: <251132.c1692874677@nixpkgs.nixlore.dev>
In-Reply-To: <251132@nixpkgs.nixlore.dev>
References: <251132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251132#issuecomment-1692874677
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking a bit further, it looks like onnx has switched to protobuf python 4
https://github.com/onnx/onnx/pulls?q=is%3Apr+protobuf+is%3Aclosed
 however trying to build master with protobuf 4 fails on some weird abseil error (after adding abseil to the list of dependencies). 

downgrading the torch propagated build input might break dependents. I don't know how many it will break though, or if it will break any. It feels like that change to downgrade the version is a little backwards, but it might be an acceptable temporary solution.
