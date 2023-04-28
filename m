From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-test: init at 1.31.1
Date: Fri, 28 Apr 2023 13:46:39 +0000
Message-ID: <227071.c1527591053@nixpkgs.nixlore.dev>
In-Reply-To: <227071@nixpkgs.nixlore.dev>
References: <227071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227071#issuecomment-1527591053
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have two different versions of @playwright/test. 

Ha I have seen that error at some point. I was told that javascript has a peculiar singleton system based on path that even symlinks could throw off. This package is a port of a package we use internally with success and that shouldn't suffer from the problem. 
Why is it that the path is a local one ? /home/user/dev/e2e-tests-ng/node_modules/@playwright/test/lib/common/testType.js:76:24
it should come from the nix store

So maybe it's a plawyright error. Have you tried clearning up NODE_PATH in case it does load an alternative playwright ?
