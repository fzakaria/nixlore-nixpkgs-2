From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Wed, 20 Sep 2023 18:19:36 +0000
Message-ID: <255657.c1728225722@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1728225722
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems we can

it's quite the mess though
```
name = if name == "packages3d" then "source.tar.gz" else "";
postFetch = if name == "packages3d" then ''
  mkdir -p $TMPDIR/repack
  mv $out/* $TMPDIR/repack/.
  rm -rf $out
  tar --create --file "$TMPDIR/repacked.tar.xz" --xz --sort=name --mode='a+rw' --mtime='1970-01-01' -C "$TMPDIR" repack
  mv $TMPDIR/repacked.tar.xz $out
''
```
(for testing i recommend changing `packages3d` to `templates` in the `name ==` as that's the smallest library)

apparently `unpackPhase` relies on the file extension to determine how to unpack things?

and this approach isn't compatible with prefetching the hash in my update script...

oh and it takes about 30 minutes on my ryzen 3600 machine with 32G RAM to compress the 5.4G output down to 379M like this...
