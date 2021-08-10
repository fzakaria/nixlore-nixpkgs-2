From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Tue, 10 Aug 2021 18:30:22 +0000
Message-ID: <133217.c896219068@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-896219068
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LLVM changes look ok to me. I'm not sure if it's a good idea to pass trough `release_version` that way (I guess it could potentially cause problems with nix-env and/or Hydra due to `recurseIntoAttrs`), AFAIK we usually use `passthru` for that but I never looked into the details / actual implementation. Access to `release_version` sounds like a good idea tough. And thanks for adding comments to the LLVM patches. I get an HTTP 404 Not Found error for https://reviews.llvm.org/file/data/ohyszloh6mmx4p2klifz/PHID-FILE-kfnsgzppcgouonbonyrv/D107020.diff so we probably need to find a stable URL to fetch Phabricator patches. I guess we can simply use https://github.com/llvm/llvm-project/commit/5060224d9eed8b8359ed5090bb7c577b8575e9e7.patch now. Otherwise the patches seem fine.
