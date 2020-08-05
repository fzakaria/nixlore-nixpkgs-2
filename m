From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: 20200127 -> 20200711
Date: Wed, 05 Aug 2020 22:49:09 +0000
Message-ID: <93678.rc466046147@nixpkgs.nixlore.dev>
In-Reply-To: <93678.patch.922596a99b87@nixpkgs.nixlore.dev>
References: <93678@nixpkgs.nixlore.dev> <93678.patch.922596a99b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93678#discussion_r466046147
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/arcanist/default.nix b/pkgs/development/tools/misc/arcanist/default.nix
> @@ -1,53 +1,48 @@
> [...]
> -    cp -R libphutil $out/libexec/libphutil
> -    cp -R arcanist  $out/libexec/arcanist
> -    ${if stdenv.isDarwin then ''
> -        echo "#! $shell -e" > $out/bin/arc
> -        echo "exec ${php}/bin/php $out/libexec/arcanist/scripts/arcanist.php "'"$@"' >> $out/bin/arc
> -        chmod +x $out/bin/arc''
> -      else ''
> -        ln -s $out/libexec/arcanist/scripts/arcanist.php $out/bin/arc''}

I believe removing this should work on darwin too, seeing as there is the newly introduced `makeWrapper` that should do the job of the previous thing, but it looks like you didn't test on darwin and I don't have one either.

Maybe you could add an `installCheckPhase` or `passthru.tests` that just validates that the binaries actually work with `--help`? And then we could use ofborg to check there's no regression here :)
