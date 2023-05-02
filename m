From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system: detect and report erroneous diamond dependency
Date: Tue, 02 May 2023 20:54:50 +0000
Message-ID: <215496.c1532137473@nixpkgs.nixlore.dev>
In-Reply-To: <215496@nixpkgs.nixlore.dev>
References: <215496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215496#issuecomment-1532137473
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct.

> The module system handles that just fine, deduplicating `D`, based on `key` or imported file name.

However, there's a good chance two versions of `D` will be referenced, in which case the file locations are different and the deduplication will not occur, which leads to errors that do not describe the root cause.

EDIT: updated the description to say not same version of `D`.
