From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: link failed with musl
Date: Fri, 05 May 2023 04:23:40 +0000
Message-ID: <229583.c1535680929@nixpkgs.nixlore.dev>
In-Reply-To: <229583@nixpkgs.nixlore.dev>
References: <229583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229583#issuecomment-1535680929
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The case is that I am packaging a binary distributed software. It provides some libraries that link against musl. This library is not used in glibc environment but included for compatibility. I need to add musl to buildInputs to prevent auto-patchelf to complain about missing libraries.

There are clearly approaches to avoid including musl in buildInputs in this case. But I just wonder it might be a issue for makeBinaryWrapper to depends on the external build environment and seek suggestions to make it more robust.
