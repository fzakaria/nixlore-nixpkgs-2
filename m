From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.protobuf: fix build after updating protobuf to 3.23.4
Date: Thu, 10 Aug 2023 07:27:16 +0000
Message-ID: <248231.rc1289679645@nixpkgs.nixlore.dev>
In-Reply-To: <248231.rc1289541043@nixpkgs.nixlore.dev>
References: <248231@nixpkgs.nixlore.dev> <248231.rc1289541043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248231#discussion_r1289679645
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
> @@ -93,6 +93,8 @@ let
>            protobuf = self;
>          });
>        };
> +
> +      inherit abseil-cpp;

> 1. You're probably right, but can you explain it to me? I realized I don't totally understand why it should or why it should not be propagated.

Looking for uses of `absl` in the output store path finds lots of uses:
```
rg absl /nix/store/yz8ykkmlnf51dp307g744852q03n6bmz-protobuf-3.23.4/include/google/
protobuf/
...
```
I would generally propagate dependencies that show up in the interface of a package.
And for the record, this should have been done in my PR, but I missed it.

> 2. Just to clarify, even if we add this to propagatedBuildInputs, I think it is still necessary to pass this along so that the Python derivation can fix up its setup.py file to refer to it directly.

Ah, I didn't know propagation wouldn't solve this.
