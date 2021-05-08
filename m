From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] rustPlatform.buildRustPackage: do not add libiconv to buildInputs
Date: Sat, 08 May 2021 20:09:37 +0000
Message-ID: <122231.c835494608@nixpkgs.nixlore.dev>
In-Reply-To: <122231@nixpkgs.nixlore.dev>
References: <122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122231#issuecomment-835494608
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall we switch this to draft so it's not accidentally merged before `libc` crate is updated to `0.2.95` which fixes the iconv issue?

But we can’t switch wholesale to 0.2.95 once it is out, we have to rely on the various upstream crates to update their lock files.

It’s really a dependency that should be tracked per derivation.

But I am fine with making this a draft. Then we have this workaround for the 21.05 release and can remove it later.

edit: seems like cannot make this a draft on my phone. Feel free to convert it!
