From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchipfs: support api/v0/get
Date: Wed, 11 Jan 2023 20:56:37 +0000
Message-ID: <136688.c1379474497@nixpkgs.nixlore.dev>
In-Reply-To: <136688@nixpkgs.nixlore.dev>
References: <136688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136688#issuecomment-1379474497
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> somehow specify multiple alternative fetchers, in case one fails, for example because the file is no longer available. Then one could do things like download a file either from the original website or from an FTP site or from archive.org or from IPFS, based on and where the file is still available and maybe also based on user preference.

sounds like [metalink](https://en.wikipedia.org/wiki/Metalink)
but yeah, nix fetchers were not designed to fetch from multiple protocols
but then, we can always use a custom fixed-output-derivation

> What if the file specified in the `url` input is already a tar archive? Then the archive is unpacked and repacked for no reason.

then the first request succeeds with http 200.
only when the first request fails with http 500, we change the api endpoint

> The `tar add` / `tar cat` functions are now deprecated in Kubo.

deprecated in favor of [/api/v0/add](https://docs.ipfs.tech/reference/kubo/rpc/#api-v0-add) and [/api/v0/get](https://docs.ipfs.tech/reference/kubo/rpc/#api-v0-get), see https://github.com/ipfs/kubo/issues/7951

> What if the IPFS API is not at localhost:5001

use `ipfs config Addresses.API`
or better, add/get files with the `ipfs` command instead of `curl`
(i guess we use `curl` for better bootstrapping of nixpkgs, but then we still need `ipfs daemon`)

```
ipfs add -r some_folder/
ipfs get some_cid -o some_name
```

> theres 0 uses of fetchipfs in nixpkgs

yepp. i needed this to build [ipfs-desktop](https://github.com/milahu/nur-packages/tree/master/pkgs/ipfs-desktop), where assets (images, etc) are stored in ipfs
