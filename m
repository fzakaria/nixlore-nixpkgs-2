From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 18:34:08 +0000
Message-ID: <259039.c1747433807@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747433807
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The size difference likely doesn't matter for machines that are able to run NixOS and having less (runtime) dependencies for these things is always nice.

The wrappers are 62K each (vs 16K before), so that comes out to 1.3M extra across all 31(!) wrappers on my system. I don't think that really moves the needle.

> The thing that is a bit of an unknown to me are unknowns in terms of musl process setups etc.. Not sure if we might be opening up another hole by going this route but the code looks straight forward and I'd consider it a musl bug if we did.

musl is specifically focused on security and simplicity, and the code is written accordingly. I'm pretty confident it's a better bet than glibc.
