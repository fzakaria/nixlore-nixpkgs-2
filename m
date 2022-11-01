From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] find-tarballs.nix: Include patches
Date: Tue, 01 Nov 2022 09:03:21 +0000
Message-ID: <188626.c1298237935@nixpkgs.nixlore.dev>
In-Reply-To: <188626@nixpkgs.nixlore.dev>
References: <188626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188626#issuecomment-1298237935
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > if you don't apply postFetch, the downloaded file will have a different hash than expected and won't be usable
> 
> In the sense of "bit-per-bit" software preservation, is the downloaded file kept? Or is it modified in place?

no, the downloaded file is not kept, we only keep the result file and its checksum, we don't know the checksum of the original file.

If you are interested, it's not that hard to download the raw patch file, but it's not possible to verify its integrity except if the `postFetch` applied on it give the expected hash.
