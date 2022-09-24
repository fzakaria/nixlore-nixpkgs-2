From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Sat, 24 Sep 2022 15:48:27 +0000
Message-ID: <103997.c1256998213@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-1256998213
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many of those packages are generated without using `mkDerivation`, since they can be installed by merely unpacking the source tarball and moving the files to its desired locations.

Here is a typical example:

```nix
fetchzip {
  name = "cooper-hewitt-2014-06-09";

  url = "https://www.cooperhewitt.org/wp-content/uploads/fonts/CooperHewitt-OTF-public.zip";

  postFetch = ''
    mkdir -p $out/share/fonts/opentype
    unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype/
  '';
####
}
```

I don't believe this would be useful, after all `pname,version` are not recognized by the fetchers (yet).

Maybe a 

```nix
let
pname = ...
version = ...
name = pname + "-" + version
in
....
inherit name;
```

would be useful?
