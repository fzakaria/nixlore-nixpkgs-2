From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Sat, 07 Oct 2023 06:51:03 +0000
Message-ID: <259039.c1751626165@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1751626165
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what work you are referring to, but I don't think the unintentional dynamic linking is anything new; the same behavior was described in [#114953 (comment)](https://github.com/NixOS/nixpkgs/issues/114953#issuecomment-792344901) in 2021 as a side effect of the PIE hardening.

Non-`PT_DYN` executables are definitionally not relocated, so position-independence of the code doesn't really mean anything. Even on x86-64, pkgsStatic doesn't produce `PT_DYN` executables. They are all loaded at 0x400000.

We should probably figure out how to make PIE work on static musl, but it's currently meaningless.
