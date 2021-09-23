From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [DRAFT] onlyoffice-documentserver-bin: init at 7.0.1
Date: Thu, 23 Sep 2021 16:15:34 +0000
Message-ID: <138818.c925960451@nixpkgs.nixlore.dev>
In-Reply-To: <138818@nixpkgs.nixlore.dev>
References: <138818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138818#issuecomment-925960451
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The binary package contains an executable which is compiled by "pkg" https://github.com/zeit/pkg
I used this fix trying to make it executable on NixOS: https://github.com/brendan-hall/nixpkgs/blob/e3b313bb59f49f10970205aafd44878d35da07e7/pkgs/development/web/now-cli/default.nix
It states:
```
    # now is a node program packaged using zeit/pkg.
    # thus, it contains hardcoded offsets.
    # patchelf shifts these locations when it expands headers.
```
When I try to run the onlyoffice file, I get a slightly different error message:
```
$ docservice
pkg/prelude/bootstrap.js:1
204,"size":325,"isFileValue":true,"isDirectoryValue":false}��������
          ^

SyntaxError: Unexpected token :
    at new Script (vm.js:84:7)
    at readPrelude (internal/bootstrap/node.js:238:17)
    at internal/bootstrap/node.js:245:22
    at internal/bootstrap/node.js:252:8
    at startup (internal/bootstrap/node.js:253:6)
    at bootstrapNodeJSCore (internal/bootstrap/node.js:660:3)
```
