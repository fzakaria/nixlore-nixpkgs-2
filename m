From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-tss-engine
Date: Sat, 12 Nov 2022 20:07:21 +0000
Message-ID: <107298.c1312561983@nixpkgs.nixlore.dev>
In-Reply-To: <107298@nixpkgs.nixlore.dev>
References: <107298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107298#issuecomment-1312561983
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error makes sense to me.  Uses openssl library functionality for invoking the engine. Openssl does not know where the tpm2-tss-engine is located.

https://github.com/tpm2-software/tpm2-tss-engine/blob/0745b9df717a6613f1415173861df46ec660b425/src/tpm2tss-genkey.c#L38-L40

Integration tests pass for me as well with my tpn2 device. I think this could be upstreamed and then the next step is adding an option for openssl 1.1.1 to have this engine installed with it.

Openssl 3 will require [tpm2-openssl](https://github.com/tpm2-software/tpm2-openssl).
