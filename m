From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.3.2 -> 5.4.0
Date: Thu, 12 Jan 2023 00:12:04 +0000
Message-ID: <207870.c1379643620@nixpkgs.nixlore.dev>
In-Reply-To: <207870@nixpkgs.nixlore.dev>
References: <207870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207870#issuecomment-1379643620
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke envoy: https://hydra.nixos.org/job/nixpkgs/trunk/envoy.x86_64-linux, but the hashes were updated so I'm not sure whether the hashes in this PR were out of date from a previous rebase, or they're non-deterministic. I'll try updating them based on what I got from ofborg:

```
error: hash mismatch in fixed-output derivation '/nix/store/10yp6hv7rzbilzik6rjrwsfqz7b7yfyh-envoy-1.23.3-deps.tar.gz.drv':
         specified: sha256-FJwLUT3NVEH6u9756n2+J83FiKGsvIvlllbDvW+wpSI=
            got:    sha256-uynV2/RWBybR2bjErDjcfoacv5vsI4GJ3SL4OF1kFOE=
```

```
error: hash mismatch in fixed-output derivation '/nix/store/xsw14ivkbmwcy4bvvh06ynfalz919s14-envoy-1.23.3-deps.tar.gz.drv':
         specified: sha256-drgZSTCDcef9jNZ6E8KtqxqkxhnQ+UiYo5CeUPBPryE=
            got:    sha256-UXTh5sCN7PJxNbTaG47YnW7aQBBtu101UjfsWU1CtBw=
```
