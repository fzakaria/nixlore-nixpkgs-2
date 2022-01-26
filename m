From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: fix path to opensc-pkcs11 shared lib
Date: Wed, 26 Jan 2022 19:16:21 +0000
Message-ID: <156889.c1022513961@nixpkgs.nixlore.dev>
In-Reply-To: <156889@nixpkgs.nixlore.dev>
References: <156889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156889#issuecomment-1022513961
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not _needed_ yes but I'm getting used to write it this way since it distinguishes the condition from the rest of the code and I find it easier to read.

---

With this commit:

```session
$ strings /nix/store/zj2nmwzj8mgp8a4i324an3xy07arvw9l-rng-tools-6.11/bin/rngd | grep opensc
/nix/store/9qpr6vrcr98mbqppmp3cqy5n28v7q0i8-opensc-0.22.0/lib/opensc-pkcs11.so
```

whereas it was previously hardcoded to `/usr/lib64/opensc-pkcs11.so` (on x86_64-linux)
