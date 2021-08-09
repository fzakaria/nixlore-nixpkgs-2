From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-tss is unable to access the tabrmd loader
Date: Mon, 09 Aug 2021 19:24:31 +0000
Message-ID: <133248.c895480295@nixpkgs.nixlore.dev>
In-Reply-To: <133248@nixpkgs.nixlore.dev>
References: <133248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133248#issuecomment-895480295
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a bit more tricky than I expected, while other python packages gets the dlopen library name patched with the exact path this is not possible in this case due to tpm2-tss doing the loading as far I understand.

Unless I remember wrong I think it might be possible to dlopen with the exact path in python before calling tpm2-tss init and ld *might* be able to resolve the already library loaded library, but I might remember wrong.

But this would also be undesirable since you cannot dynamically resolve loaders this way I assume.
