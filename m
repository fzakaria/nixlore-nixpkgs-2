From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 15 Nov 2022 15:13:46 +0000
Message-ID: <189977.rc1022917835@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc988891741@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc988891741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1022917835
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/foundation/default.nix b/pkgs/development/compilers/swift/foundation/default.nix
> @@ -0,0 +1,60 @@
> +{ lib

I wasn't aware of that one. It's the same repo, but It looks like it uses a different build system (not CMake), and only builds the `CoreFoundation` subdirectory. It's also part of early Darwin bootstrap stages. I'm a little scared to touch it, tbh. 🙂

I think a key difference is that 'my' Foundation is only used on non-Darwin, while 'that' Foundation is only used on `x86_64-darwin` specifically. Really not sure what to do here.
