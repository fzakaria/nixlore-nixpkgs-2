From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Tue, 24 Aug 2021 08:58:07 +0000
Message-ID: <135345.c904457357@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-904457357
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it'll tell you the precise problem

Correct. This is a code-signing issue and most possibly related to #132660

```
kernel: ignoring detached code signature on 'ghc' with cdhash '6b0c137429d3d8ff8ff96c9a633485395fe95f25' because it is invalid, or not a simple adhoc signature.
kernel: CODE SIGNING: process 30727[ghc]: rejecting invalid page at address 0x104344000 from offset 0x0 in file "/nix/store/2zjkgh2c1lp4j10xdlgyrfs4jlj641dv-ghc-8.10.6/lib/ghc-8.10.6/bin/ghc" (cs_mtime:1.0 == mtime:1.0) (signed:1 validated:1 tainted:1 nx:0 wpmapped:0 dirty:0 depth:0)
```
