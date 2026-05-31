From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Sun, 31 May 2026 04:01:28 +0000
Message-ID: <205690.c4585652930@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4585652930
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When enabled, only attrs in env become exported environment variables. 

Do note that not even this is true. Stdenv itself is the one who exports them by reading the `env` associated array that is read from `NIX_ATTRS_SH_FILE`
https://github.com/NixOS/nixpkgs/blob/507c78db9f50b400f77556cc72b2c9095e5eb0fa/pkgs/stdenv/generic/setup.sh#L571-L577
