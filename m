From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add teos package (The Eye of Satoshi) with clightning watchtower plugin
Date: Thu, 13 Oct 2022 12:49:58 +0000
Message-ID: <195782.c1277558926@nixpkgs.nixlore.dev>
In-Reply-To: <195782@nixpkgs.nixlore.dev>
References: <195782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195782#issuecomment-1277558926
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build error on darwin:

```
ld: framework not found Security
```

Please add `Security` conditionally for darwin to `buildInputs` and add the following to all-packages.nix:

```
inherit (darwin.apple_sdk.frameworks) Security;
```
