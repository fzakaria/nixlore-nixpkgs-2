From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Wed, 07 Apr 2021 14:18:03 +0000
Message-ID: <118018.c814952995@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#issuecomment-814952995
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I rebased and tested (f72679274841a30fab267abce66456d5f59344f8) that the `/home/jane` directory had the correct owner. However, then I tested without `fakeroot` and that also worked since the permissions of the filesystem content comes from the `layer.tar` files of the individual layers and not from the final `image.tar` tarball. Hence, I'm not sure whether I should just revert to not using `fakeroot` or if there is a need to be careful about permissions in the top-level tarball.


Below is the directory structure of `image.tar` whereas the relevant file ownership and permissions are defined in the `layer.tar` files you can find in the layer directories.
```
.
├── 39fed29e4cc7101f7eb2642bb869e5782ac221cd28c7acd1d064a91d4899d1d3
│   └── layer.tar
├── 3af8acdfcfc4739564c601ed9627bb0b355dd69c448c91cb80ba8c81fba629ac
│   └── layer.tar
├── 5f5bf9d1c63936d60e0498b631fc73da78a70c67c0bcdadeac329ec3c352abcc
│   ├── json
│   ├── layer.tar
│   └── VERSION
├── 72a5638959d5b3c782df620929cd69b8a7b8bf13754a1443a453b80a951b10dd.json
├── 8532cae260ada964dde77c10a69659af894816a56f068239d0a75a083e929324
│   ├── json
│   ├── layer.tar
│   └── VERSION
├── b694a01e96a6e987467b55d54d0f386e435be107e2e17b8bdaaeb885fef1d742.json
├── f23aa867696eadbb163ec77f363261d3521c8498abb1c73112eaf45be8f877b8.json
├── manifest.json
└── repositories
```
