From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: makeWrapper buildInputs to nativeBuildInputs, makeWrapper: use proper shell when cross-compiling
Date: Mon, 22 Feb 2021 14:19:44 +0000
Message-ID: <112276.c783408090@nixpkgs.nixlore.dev>
In-Reply-To: <112276@nixpkgs.nixlore.dev>
References: <112276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112276#issuecomment-783408090
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for cleaning things up :+1:

FYI this broke `elasticsearch6` and `elasticsearch7` with `enableUnfree = true`. They had a trap of overwriting `nativeBuildInputs` to add `autoPatchelfHook`, which removes `makeWrapper` and fails with:

```
installing
/nix/store/zf4mhdlksqlfnqi2psdkfpcdbm56jw1f-stdenv-darwin/setup: line 1321: wrapProgram: command not found
builder for '/nix/store/1ky7sybw853746gxcl3f64ybs2y4gjdx-elasticsearch-7.5.1.drv' failed with exit code 127
```
