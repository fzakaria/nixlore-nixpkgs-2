From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tillitis-{gateware,firmware,qemu}: init at 23.03.1
Date: Wed, 26 Apr 2023 22:12:24 +0000
Message-ID: <227404.c1524106773@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404#issuecomment-1524106773
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and locked down.

I assume this means you've blown some kind of "no more programming" eFuse, rather than letting the user do so themselves.

Is this mentioned anywhere in the documentation?

I feel somewhat bait-and-switched here.  How is the user supposed to know what bitstream is on the FPGA if they can't load it themselves?  If they can't generate their own UDS how can they be sure you didn't keep a copy of it?

Since the FPGA programming pins aren't accessible via USB (or at least shouldn't be) and these ICE FPGAs are not tamper-proof devices (i.e. they are not secure against physical attack) I'm not sure what threat model this is intended to protect against.

Edit: wow, looks like there was a [rug pull](https://github.com/tillitis/tillitis-key1/commit/fddfd88db2f4950449e942bdee5f1b191b12a6dd#diff-c86c36557cae9136c3529f9b9c63989c1856c1ca1580970dae887e0261a5ba25L22) three weeks ago.  This is pretty disorienting for people who've been following your project for many months.  You should [be more up-front about this](https://github.com/tillitis/tillitis-key1/pull/119).
