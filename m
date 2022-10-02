From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Sun, 02 Oct 2022 07:43:57 +0000
Message-ID: <185866.c1264576244@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1264576244
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I can just drop the dependency on `contrib/.git` in the upstream ble.sh. Instead, we can rely on `contrib/contrib.mk`, and actually the current `GNUmakefile` already depends on `contrib/contrib.mk` through the `include` directive.

However, even though we can drop the dependency on `contrib/.git`, `make` still depends on `.git` of the main repository to determine the hash in the version string such as `xxxxxxx` in `0.4.0-devel3+xxxxxxx`.

----

```bash
    sed -iE "/git submodule update/d" GNUmakefile
```

I'm not sure if it is intensional, but the option `-iE` means "*to create a backup file suffixed with `E` and rewrite the file in-place*" (the backup is `GNUmakefileE` in this case). To begin with, `-i` is supported by GNU/BSD sed (with slightly different treatments of the option argument) but not specified by POSIX. I heard the option `-E` of `sed` is in the draft of the next POSIX standard (but somehow I don't have an access to the draft even though I registered myself to the Austing Group mailing list).
