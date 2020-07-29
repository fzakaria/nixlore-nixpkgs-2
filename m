From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openhantek6022: init at 3.1.1
Date: Wed, 29 Jul 2020 20:31:19 +0000
Message-ID: <93613.c665910581@nixpkgs.nixlore.dev>
In-Reply-To: <93613@nixpkgs.nixlore.dev>
References: <93613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93613#issuecomment-665910581
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I finally get it:
The first check `grahamcofborg-eval`
Is the parent for `grahamcofborg-eval-package-list-no-aliases`, which failed, and that failed because 
```
nix-env -qa --json --file . --arg config { allowAliases = false; }
```
 hides aliasses, which results in
```
... openhantek6022/default.nix:1:1 called without required argument 'libusb' ...
```
