From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: Short-circuit unmatchedDefns when configs is empty
Date: Wed, 03 Nov 2021 20:06:51 +0000
Message-ID: <144022.c959930854@nixpkgs.nixlore.dev>
In-Reply-To: <144022@nixpkgs.nixlore.dev>
References: <144022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144022#issuecomment-959930854
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil  That's all, as far as I'm concerned.

There's potential for more laziness, allowing `mkOption` to be replaced by bottom, by removing the `count` call and making `unmatchedDefns` tree-shaped, but I'm not going there with this PR. It seems rather too invasive because that data structure also affects types.
EDIT: coming to think of it, merging before the type merges should be fine as long as it happens on a "per-module" basis. (Scare quotes because that includes `mkMerge` items. Not sure what the term is for that) Still not going there with this PR though.
