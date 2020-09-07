From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Mon, 07 Sep 2020 18:06:24 +0000
Message-ID: <93560.c688460647@nixpkgs.nixlore.dev>
In-Reply-To: <93560@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688460647
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hummm. That is very odd as the purpose of the patch was to honour `$TMP` and not to ignore it. If you look at the [original code](https://github.com/twhitehead/nixpkgs/blob/800a3e510e8b24286b2d1eb0767b24fbff5cb4b2/pkgs/build-support/wrapper-common/utils.bash#L68)

```bash
    # Otherwise, the path should refer to the store or some temporary
    # directory (including the build directory).
    test \
        "$p" != "/dev/null" -a \
        "${p:0:${#NIX_STORE}}" != "$NIX_STORE" -a \
        "${p:0:4}" != "/tmp" -a \
        "${p:0:${#NIX_BUILD_TOP}}" != "$NIX_BUILD_TOP"
```

it clearly entirely ignores the setting of `$TMP` and just checks for `/tmp`. The only reason it wasn't blowing things up in most cases was that `$NIX_BUILD_TOP` happened to also be set the same as `$TMP`.

@vcunat do you have an example package where the problem was that the patch wasn't honouring `$TMP` that I can dig into and see if I can figure out what went wrong? Thanks!
