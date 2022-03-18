From: "maxice8" <maxice8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: 3.7.0 -> 3.9.0
Date: Fri, 18 Mar 2022 19:11:21 +0000
Message-ID: <163248.c1072725146@nixpkgs.nixlore.dev>
In-Reply-To: <163248@nixpkgs.nixlore.dev>
References: <163248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163248#issuecomment-1072725146
X-GitHub-Login: maxice8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep you're right apk-tools is missing. Should we wrap it as a dependency with:
> 
> ```
> wrapProgram $out/bin/abuild \
>   --prefix PATH : ${lib.makeBinPath [ apk-tools ]}
> ```
> 
> ?

Yes but it is not only `abuild` is a shellscript provided.

I think this should cover all Shellscripts provided by the `abuild` package

```sh
for prog in abuild abuild-keygen abuild-sign newapkbuild abump apkgrel buildlab checkapk; do
    wrapProgram $out/bin/$prog \
       --prefix PATH : ${lib.makeBinPath [ apk-tools ]}
done
```

The `apkbuild-cpan` `apkbuild-pypi` and `apkbuild-gem-resolver` are perl, perl and ruby scripts respectively and they have their own dependencies as noted in `abuild`'s [APKBUILD](https://git.alpinelinux.org/aports/tree/main/abuild/APKBUILD), we might want to look into those at a later date, I really want 3.9.0 to get in to fix a serious bug in the `checksum` subcommand
