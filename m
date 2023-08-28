From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Call for help: build failure: tensorflow
Date: Mon, 28 Aug 2023 19:26:11 +0000
Message-ID: <250245.c1696251262@nixpkgs.nixlore.dev>
In-Reply-To: <250245@nixpkgs.nixlore.dev>
References: <250245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250245#issuecomment-1696251262
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, Tensorflow compiles fine when the reverse dependencies of abseil (its Python wrapper, grpc(io) and its Python wrapper, `protobuf`) aren't taken from the system anymore (example build script patch: https://github.com/zeuner/nixpkgs/commit/bcc36f91c93f6be1ab01224f2fbcaf7a82763896).

I would prefer using more system packages, but this might require help from someone who knows more about Tensorflow's build process. In particular, I think it would be better if abseil-cpp could also be taken from the system. `com_google_absl` is even among Tensorflow's `VALID_LIBS` that allow using the system version, but actually doing so seems non-trivial. The way it's currently done, `protobuf` is taken from the system and thereby pulls in the system `abseil-cpp`, while Tensorflow adds its own `abseil-cpp` library.

Also, are there any details regarding the vulnerability warning? The available information about the CVE (e.g. https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-33976) is not very informative. Will it help to just upgrade Tensorflow?
