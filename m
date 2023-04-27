From: "mchack-work" <mchack-work@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tillitis-{gateware,firmware,qemu}: init at 23.03.1
Date: Thu, 27 Apr 2023 09:28:05 +0000
Message-ID: <227404.c1525256261@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404#issuecomment-1525256261
X-GitHub-Login: mchack-work
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry you feel bait-and-switched.

Currently only the locked-down end-user version is available in the
shop.

We will update the documentation and the shop to state very clearly that
this is a locked-down version.

The plan is to sell at least two products: A locked-down end-user TKey
and a Dev Kit with an empty TKey and a programmer board. The latter
was what we gave out during the Open Source Firmware Conference in
September but we're having some delays in getting it to the shop with
the latest revision of the PCB.

You can verify the TKey you have with the tkey-verification program.
This won't verify the bitstream but it will verify that the computed
CDI is the same as when we provisioned it (thus proving that it's the
same UDS, part of the bitstream) and the firmware is unchanged. The
firmware is reproducible and you can check the hash after source audit
and compiling, if you like.

You have no way of knowing if we kept the UDS (we don't) but you are
encouraged to use a User Supplied Secret (USS) when using the TKey.
The USS is used together with the UDS and a hash of the loaded device
app to produce the CDI that is used for key derivation.
