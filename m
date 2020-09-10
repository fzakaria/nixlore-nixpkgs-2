From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should also accept $TMP, $TMPDIR and $TEMP, $TEMPDIR
Date: Thu, 10 Sep 2020 16:35:32 +0000
Message-ID: <97597.c690469753@nixpkgs.nixlore.dev>
In-Reply-To: <97597@nixpkgs.nixlore.dev>
References: <97597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97597#issuecomment-690469753
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the more clean. If you have a specific list of acceptable paths, an exact whitelist seems like a better filter than an approximate blacklist to me.

It is unfortunate that a temporary location is a bit messy, but `$TMP`, `$TMPDIR`, and `$TEMP` are all the ones set by `nix-shell` and the likes. Actually, when I went to double checked this, I noted that the correct list is `$TMP`, `$TMPDIR` and `$TEMP`, `$TEMPDIR`. I'll update the patch

```bash
[nix-shell:~]$ env | egrep 'T[^=]*MP[^=]*='
...
TMP=/run/user/1000
TMPDIR=/run/user/1000
TEMPDIR=/run/user/1000
TEMP=/run/user/1000
```

In the original patch I just did `$TMP` as I assumed it was representative of the lot of them, but I figured making it exact was probably better to avoid any possibility of a corner case at some point. I can switch it back to just $TMP if people want. The point of this patch was to include `/tmp` regardless of the setting of any environment variables as it seems not all programs/build scripts honour them.
