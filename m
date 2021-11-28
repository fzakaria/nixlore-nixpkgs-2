From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flex: use fetchurl instead of fetchpatch to avoid extra depends
Date: Sun, 28 Nov 2021 15:18:11 +0000
Message-ID: <147678.c981102886@nixpkgs.nixlore.dev>
In-Reply-To: <147678@nixpkgs.nixlore.dev>
References: <147678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147678#issuecomment-981102886
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds reasonable. Added the following comment to file header:

```
# Avoid 'fetchpatch' to allow 'flex' to be used as a possible 'gcc'
# dependency during bootstrap. Useful when gcc is built from snapshot
# or from a git tree (flex lexers are not pre-generated there).
```
