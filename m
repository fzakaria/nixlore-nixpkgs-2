From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluffychat failed to build
Date: Sun, 11 Dec 2022 01:00:38 +0000
Message-ID: <196803.c1345422677@nixpkgs.nixlore.dev>
In-Reply-To: <196803@nixpkgs.nixlore.dev>
References: <196803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196803#issuecomment-1345422677
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to me like some input is not properly pinned, because I am getting a different hash:

```
error: hash mismatch in fixed-output derivation '/nix/store/8vv7y4zw0ipb4jczzbfyv0r1bfbcj9mg-fluffychat-1.2.0-deps-flutter-v2.10.5-x86_64-linux.tar.gz.drv':
         specified: sha256-1PDX023WXRmRe/b1L+6Du91BvGwYNp3YATqYSQdPrRY=
            got:    sha256-b4BSOTnA3118HnzG8knLxFBu9NVn5puG/XesacySo10=
error: 1 dependencies of derivation '/nix/store/jnrpaiamx5fx7psq6v1f8fvza30m92ic-fluffychat-1.2.0.drv' failed to build
```

`shell -p nix-info --run "nix-info -m"`:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.20221206.1c9ffcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(user): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/channels/nixpkgs`
```

@mkg20001
