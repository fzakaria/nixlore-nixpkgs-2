From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Sun, 07 Jan 2024 22:39:36 +0000
Message-ID: <254369.c1880201346@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-1880201346
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i looked into this more with some digging into the yarn codebase and it seems like we've got a few issues:
- newer yarn has a `resolution` key instead of a URL, in the format of `name@protocol:version`, (ex. `@aashutoshrathi/word-wrap@npm:1.2.6`) so we have to construct the URL to download ourselves
- checksums are now hex encoded and based on, from what i could tell, a zipfile of the actual files on disk. what confuses me is that the zipfile compression seems to be configurable, which i can only assume will interfere with the hashes...

this is possible to fix but imo the better solution would be to find some way to use yarn cli to do the actual fetching and validation because this is much more complicated
