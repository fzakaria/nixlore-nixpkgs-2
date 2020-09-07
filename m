From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Mon, 07 Sep 2020 19:01:04 +0000
Message-ID: <93560.c688476300@nixpkgs.nixlore.dev>
In-Reply-To: <93560@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688476300
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't the failure in this case be due to the [earlier line](https://github.com/libbpf/libbpf/blob/v0.1.0/scripts/check-reallocarray.sh#L4) that sets `tfile` assuming `/tmp` is the temporary location and not `$TMP`?

```bash
tfile=$(mktemp /tmp/test_reallocarray_XXXXXXXX.c)
...
"$@" $tfile -o $ofile >/dev/null 2>&1
```
Perhaps we are saying the same thing but in different ways? In any event, I believe this would be addressed by adjusting the patch to accept all of `/tmp`, `$TMP`, `$TEMP`, and `$TMPDIR`.
