From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Wed, 25 Aug 2021 17:24:56 +0000
Message-ID: <133537.c905728949@nixpkgs.nixlore.dev>
In-Reply-To: <133537@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#issuecomment-905728949
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @r-rmcgibbo and @SuperSandro2000 for your suggestions.  I applied most of them.

* Dear @SuperSandro2000, I replaced some `printf` calls with `echo`.  However, I'm a bit reluctant in cases where string substitution takes place, like

  ```shell
  printf 'patchPpdFileCommands: decompressing %s gzipped ppd file(s) in %s\n'  \
    "$(grep -cz '^' < gzipped)"  \
    "$ppdroot"
  ```
  I consider the usage of a "template string" more readable.  Besides, `printf` feels more robust (to me).  I'm not sure if all `echo` implementations that might come into play here can handle situations where parts of the string look like a command line option.  What do you think?

  I applied all of your remaining suggestions; I hope I found all instances.

* Following @r-rmcgibbo 's suggestion, I added two commits that add calls to `preInstall` and `postInstall` to the build recipes of `cups-kyocera` and *to both affected versions* of `samsung-unified-linux-driver`.  I didn't want the build recipes of the different version to deviate.  Besides @vanzef (`cups-kyocera`) and @jokogr (`samsung-unified-linux-driver` version 4.01.17), one commit also touches a package maintained by @tohl (`samsung-unified-linux-driver` version 1.00.36).

  Dear @vanzef, @jokogr and @tohl, I hope you agree with these changes.  You might want to test these packages.

I also used the opportunity to fix a bug that would occur if `patch-ppd-files` finds compressed ppd files with capitalized names.  Besides, I rearranged script comments a bit for readability.
