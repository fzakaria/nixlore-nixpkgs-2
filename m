From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] python3Packages.sphinx: fails to build on staging
Date: Sat, 27 Nov 2021 01:28:58 +0000
Message-ID: <147547.c980482113@nixpkgs.nixlore.dev>
In-Reply-To: <147547@nixpkgs.nixlore.dev>
References: <147547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147547#issuecomment-980482113
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected down to
```
commit 8e1914d43f72ef44cc4d63f662ec4ce589a784ba
Author: toonn <toonn@toonn.io>
Date:   Tue Sep 28 14:49:39 2021 +0200

    sphinx: Update FOD source hash

    The hash has changed because of the renamed file but will no longer vary
    depending on whether the filesystem where it is calculated is
    case-sensitive or not.

 pkgs/development/python-modules/sphinx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 ```
@toonn, maybe you know what is happening here? Could it be that test never worked on linux?
