From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Sat, 01 Apr 2023 22:22:25 +0000
Message-ID: <223664.c1493142593@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1493142593
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started editing cudatoolkit's `common.nix` and got a weird feeling that there was a lot of bash that wasn't supposed to be there. I totally forgot we hadn't https://github.com/NixOS/nixpkgs/pull/178440 merged 👀 .

Current state: this PR seems the libstdc++ mismatch issue the redist cuda packages and a number of their users (cf. easyocr with its dependencies).

I have introduced a helper python package, `load_libstdcxx`, that should help us avoid similar mistakes in future. The semantics of the package is that ships an importable python module, and this module should ask for some libstdc++ symbols, that old libstdc++ haven't got. Currently it's `std::condition_variable`, same as seen in zeromq, but we might have to update it. I expect that we'll know when we need to update it, because the package verifies that it's actually capable of failing.

The run file-based cudatoolkit should be handled in a separate PR, because it doesn't make sense to touch it until the autoPatchelfHook rewrite has been merged
