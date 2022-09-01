From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: init at 0.8.11
Date: Thu, 01 Sep 2022 01:41:58 +0000
Message-ID: <188987.c1233633961@nixpkgs.nixlore.dev>
In-Reply-To: <188987@nixpkgs.nixlore.dev>
References: <188987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188987#issuecomment-1233633961
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The compiler is usually not backward compatible-- people pin different versions all the time

In this PR's case you are adding 0.8.11 in addition to the existing 0.8.13. However the 0.8.13 is supposed to be a bug fix release comparing to 0.8.11. When solc introduce backward incompatible change they will bump the version number from 0.8.x to 0.9.x (see [version pragma](https://docs.soliditylang.org/en/develop/layout-of-source-files.html#version-pragma))

Also I looked at some contracts in the Move repo (by [searching it on GitHub](https://github.com/move-language/move/search?q=%22pragma+solidity%22)) it looks like they are all pined with `^` (e.g. `pragma solidity ^0.8.10;`), which means the contract are supposed to also work with solc 0.8.13
