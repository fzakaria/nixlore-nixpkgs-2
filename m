From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neon: 0.31.2 -> 0.32.2
Date: Sat, 12 Mar 2022 08:33:45 +0000
Message-ID: <159603.c1065841442@nixpkgs.nixlore.dev>
In-Reply-To: <159603@nixpkgs.nixlore.dev>
References: <159603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159603#issuecomment-1065841442
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that on `staging` and `staging-next` after 2cbb397acf58a32d8b75f6caf1878d4fae409742 `neon: 0.31.2 -> 0.32.2` `cataver fails to build as:

```
$ nix build -f. -L cadaver
...
       > checking for openssl pkg-config data... no
       > checking for library containing RSA_new... not found
       > configure: error: could not find library containing RSA_new
```
