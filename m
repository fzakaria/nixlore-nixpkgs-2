From: "JesusMtnez" <JesusMtnez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloop: 1.4.3 -> 1.4.4
Date: Wed, 02 Sep 2020 07:13:54 +0000
Message-ID: <96953.c685402155@nixpkgs.nixlore.dev>
In-Reply-To: <96953@nixpkgs.nixlore.dev>
References: <96953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96953#issuecomment-685402155
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tomahna I saw you are maintaining this pkg. I have tried to upgrade, but I haven't found the proper way to calculate the hashes for `darwin` and `linux`. Is there a special process for it?

Right now, I am replicating the installation process in a shell, but I am not obtaining the expected hash for Linux (I do not have a proper way to test it for MacOS).

```
nix-shell -p coursier
> wget https://github.com/scalacenter/bloop/releases/download/v1.4.4/bloop-coursier.json
> coursier install --install-dir out --install-platform x86_64-pc-linux --default-channels=true --channel bloop-coursier.json --only-prebuilt=true bloop
> sed -i '5,$ d' out/bloop
> nix-hash --type sha256 --flat --base32 out/bloop
```

But the result using the `hash` from that is giving me:
```
hash mismatch in fixed-output derivation '/nix/store/d46jblh435xy9r21vvn27j5xa29vr45b-bloop-coursier-1.4.4':
  wanted: sha256:0hggdqjx95bzc3s90aspcb89i51wz17cbn29jx9ndhm18x0ymja1
  got:    sha256:0hf0priy93zqba78a9nvbgl3mzwlc4jz43gz7cv2cdkj6x0lp0y1
```
