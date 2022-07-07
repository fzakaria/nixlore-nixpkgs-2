From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_3: 3.0.4 -> 3.0.5; openssl_1_1: 1.1.1p -> 1.1.1q
Date: Thu, 07 Jul 2022 09:59:13 +0000
Message-ID: <180281.c1177341577@nixpkgs.nixlore.dev>
In-Reply-To: <180281@nixpkgs.nixlore.dev>
References: <180281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180281#issuecomment-1177341577
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I does not look like the https://github.com/NixOS/nixpkgs/pull/179333 was backported. The issue however only affects openssl 3.0, which is not the primary version used on release-22.05

```
❯ rg openssl_3_0
pkgs/top-level/all-packages.nix
20023:    openssl_3_0;
22077:    openssl = openssl_3_0;
22087:    openssl = openssl_3_0;

pkgs/servers/misc/oven-media-engine/default.nix
8:, openssl_3_0
35:  buildInputs = [ openssl_3_0 srt zlib ffmpeg libvpx libopus srtp jemalloc pcre2 libuuid ];

pkgs/development/libraries/openssl/default.nix
203:  openssl_3_0 = common {
```
