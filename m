From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Tue, 28 Feb 2023 08:28:38 +0000
Message-ID: <218035.c1447767332@nixpkgs.nixlore.dev>
In-Reply-To: <218035@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#issuecomment-1447767332
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For wrapping the compiler, we could probably do something like
```
  gcc11Stdenv = overrideCC gccStdenv buildPackages.gcc11;
```
and use `wrapCC` on top of the `cuda` compiler. That way we could get a `cudaStdenv`.
