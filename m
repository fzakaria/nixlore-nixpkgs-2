From: "KaiLemke" <KaiLemke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dgraph-alpha.service is broken
Date: Sat, 14 Jan 2023 19:53:33 +0000
Message-ID: <210746.c1382901539@nixpkgs.nixlore.dev>
In-Reply-To: <210746@nixpkgs.nixlore.dev>
References: <210746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210746#issuecomment-1382901539
X-GitHub-Login: KaiLemke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For comparison: If I start a docker container with https://hub.docker.com/layers/dgraph/standalone/v22.0.1/images/sha256-f649c7e17a0c9c7fd5fce4a0b398c3d16a9ed67bbbb59d3096985f204e091435?context=explore, I get no logs about this acl flag and `dgraph version` looks like this:
```
root@c642d9fce01c:/dgraph# dgraph version

Dgraph version   : v22.0.1
Dgraph codename  : dgraph
Dgraph SHA-256   : 52c4ae7b827c72a04325af9659642c099faf8f2d7dcb2f2326f777b78cd3b749
Commit SHA-1     : 7fb5291
Commit timestamp : 2022-11-11 04:13:12 +0000
Branch           : release/v22.0.1
Go version       : go1.18.5
jemalloc enabled : true

For Dgraph official documentation, visit https://dgraph.io/docs.
For discussions about Dgraph     , visit https://discuss.dgraph.io.
For fully-managed Dgraph Cloud   , visit https://dgraph.io/cloud.

Licensed variously under the Apache Public License 2.0 and Dgraph Community License.
Copyright 2015-2021 Dgraph Labs, Inc.
```

I get the same failure just running `dgraph zero & dgraph alpha` with dgraph from `nix shell 'nixpkgs/nixos-22.11#dgraph'`.

The version from nixos-22.05 worked fine, though the version output differed also:

docker dgraph/standalone:21.12.0:
```
root@8ecde959ca9a:/dgraph# dgraph version

Dgraph version   : v21.12.0
Dgraph codename  : zion
Dgraph SHA-256   : 078c75df9fa1057447c8c8afc10ea57cb0a29dfb22f9e61d8c334882b4b4eb37
Commit SHA-1     : d62ed5f15
Commit timestamp : 2021-12-02 21:20:09 +0530
Branch           : HEAD
Go version       : go1.17.3
jemalloc enabled : true

For Dgraph official documentation, visit https://dgraph.io/docs.
For discussions about Dgraph     , visit https://discuss.dgraph.io.
For fully-managed Dgraph Cloud   , visit https://dgraph.io/cloud.

Licensed variously under the Apache Public License 2.0 and Dgraph Community License.
Copyright 2015-2021 Dgraph Labs, Inc.
```

nix shell:
```
/home/kai〉dgraph version                                                                     01/14/2023 08:28:15 PM

Dgraph version   : 21.12.0-oss
Dgraph codename  :
Dgraph SHA-256   : a563adbc35aa085d39b33846b2eb3290594ae441046f5d6ce102968bd36f1c5c
Commit SHA-1     :
Commit timestamp :
Branch           :
Go version       : go1.17.13
jemalloc enabled : false

For Dgraph official documentation, visit https://dgraph.io/docs.
For discussions about Dgraph     , visit https://discuss.dgraph.io.
For fully-managed Dgraph Cloud   , visit https://dgraph.io/cloud.

Licensed under the Apache Public License 2.0.
Copyright 2015-2021 Dgraph Labs, Inc.
```

What's different in 22.11 is, that the go version is different from the official docker image, in 22.05 not.
