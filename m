From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Tue, 20 Jun 2023 10:37:49 +0000
Message-ID: <238331.c1598529525@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1598529525
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My concern with #237512 especially is that it introduces new API surface which becomes obsolete as soon as we remove functions from the platform set—requiring another breaking change to remove it.

Hardly anyone would have to use this function, because equality on `stdenv.*Platform` can work just fine for any single `stdenv`, by making sure that an identical value is put in both attributes, as early as possible when invoking Nixpkgs and/or constructing stdenv. See https://github.com/NixOS/nixpkgs/pull/237427#issuecomment-1588235885

Have we considered the alternative of disabling `==` equality altogether? Isn't `canExecute` a better relation to use anyway?
