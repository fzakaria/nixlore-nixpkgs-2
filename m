From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Wed, 01 Nov 2023 19:39:34 +0000
Message-ID: <254845.c1789545834@nixpkgs.nixlore.dev>
In-Reply-To: <254845@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#issuecomment-1789545834
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and rebased the first 4 commits on a recent NixOS unstable -- no changes there. Following @arcz's suggestion I've also updated `ipp-crypto` from 2021.7 -> 2021.9.0, which allows us to remove the dependency on EOL OpenSSL v1.1!

After testing on my Azure gen2 NixOS VM ([DCsv3](https://learn.microsoft.com/en-us/azure/virtual-machines/dcv3-series)) I can confirm that everything appears to be in working order. This includes the NixOS `aesmd` service; I think it failed previously due to a minor misconfiguration issue on my part...
