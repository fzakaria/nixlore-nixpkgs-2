From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Wed, 15 Mar 2023 14:26:35 +0000
Message-ID: <193679.c1470105677@nixpkgs.nixlore.dev>
In-Reply-To: <193679@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#issuecomment-1470105677
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've upgraded to `0.16.0` which should resolve ARM build issues. But I had to re-add the Nim compiler compilation, since without the submodule pinned version of `1.6.11`(`b1a0467f`) it fails with:
```
/build/source/vendor/nim-confutils/confutils.nim:905:28 Error: invalid pragma: warning[BareExcept]: off
```
So we can't make use of `USE_SYSTEM_NIM=1`, at least for this release.
