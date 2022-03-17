From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Flakes] abook refuse to evaluate error on darwin while I don't use it
Date: Thu, 17 Mar 2022 22:50:29 +0000
Message-ID: <164634.c1071726715@nixpkgs.nixlore.dev>
In-Reply-To: <164634@nixpkgs.nixlore.dev>
References: <164634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164634#issuecomment-1071726715
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By grepping through nixpkgs, `lbdb` depends on `abook` by default. (see https://github.com/NixOS/nixpkgs/blob/c484c5788e643862dd70adf45e99eb1919145603/pkgs/tools/misc/lbdb/default.nix#L7). However, abook is only lists linux as supported https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/misc/abook/default.nix#L28. (Im not sure if this this is just nixpkgs or abook in general)

Up until https://github.com/NixOS/nixpkgs/commit/a9b8e7d21d27cdadbfed53aef8abcfbb373de691, lbdb has not depended on abook by default. Perhaps a mistake was made while refactoring. @AndersonTorres 

In the meantime, you can just override the `lbdb` package.
