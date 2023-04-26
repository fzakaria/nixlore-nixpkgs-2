From: "icecreammatt" <icecreammatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocketbase: 0.13.4 -> 0.15.1
Date: Wed, 26 Apr 2023 01:23:05 +0000
Message-ID: <228237.c1522629538@nixpkgs.nixlore.dev>
In-Reply-To: <228237@nixpkgs.nixlore.dev>
References: <228237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228237#issuecomment-1522629538
X-GitHub-Login: icecreammatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to make sure I did this properly, I took the two SHA values and blanked them out and then build locally and then replaced them with the values it shows as expected output. Is this correct?

The `--rev` value comes from the commit on this tag here: https://github.com/pocketbase/pocketbase/releases/tag/v0.15.1

Edit: Reading more into this I think this is correct. I tried doing this and got the same values:

```bash
nix-prefetch-git git@github.com:pocketbase/pocketbase/ --rev a2a170ad8208b9aeb34692c729b17f0bd6ede112

nix hash to-sri 1df1jx49n1rvb8gcfvj34cc3c701xl7sx2la74lc6b4rxw14l6sb --type sha256
sha256-SxtKAu+ZLMMoOYqKrg/tARw2GCNDbsceWjsHm0iXwbU=
```

Then after running a build I saw:

```bash
error: hash mismatch in fixed-output derivation '/nix/store/xn54iqwdrag5yzgwdlchr6m7pgxs7k2k-pocketbase-0.16.1-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-OknAntETXDJVl2i5ie1VwsbGmcbRWA+MJomaCIgdKDo=
```
