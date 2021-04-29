From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Thu, 29 Apr 2021 01:02:42 +0000
Message-ID: <120489.c828877143@nixpkgs.nixlore.dev>
In-Reply-To: <120489@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#issuecomment-828877143
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[20:25:29] <samueldr> max output size is 2147483648
[20:27:16] <samueldr> is that once the NAR is compressed?
[20:27:59] <lukegb> yes
[20:31:26] <samueldr> right
[20:31:48] <samueldr> still, odd that it's over only sometimes?
[20:32:34] <lukegb> I guess building the image is non-deterministic
[20:32:41] <lukegb> and we're _just_ close to the limit
[20:34:58] <samueldr> ~1705414492.16 bytes
[20:35:28] <samueldr> I would be surprised that it is *that much* irreproducible
[20:35:42] <samueldr> output size from https://hydra.nixos.org/build/142182234#tabs-details
```
Oops
```
[21:08:29] <lukegb> I was wrong, it's the size of the NAR but uncompressed
```
