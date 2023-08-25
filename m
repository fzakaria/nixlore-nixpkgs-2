From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: fix build
Date: Fri, 25 Aug 2023 04:28:42 +0000
Message-ID: <251132.c1692739447@nixpkgs.nixlore.dev>
In-Reply-To: <251132@nixpkgs.nixlore.dev>
References: <251132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251132#issuecomment-1692739447
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two things broken
one is similiar to https://github.com/NixOS/nixpkgs/pull/251151#issuecomment-1692485096

the other one there is a collision of dependency for protobuf. one from torch and another from onnxruntime.  torch uses v4, and onnxruntime uses v3. and the torch ci currently uses v3. thinking we should downgrade torch to use v3 because of that but that might cause other packages to break.  not sure what is the best way to fix it. any advice is welcome. @happysalada
