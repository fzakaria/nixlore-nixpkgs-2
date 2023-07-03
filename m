From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.couchbase: 3.2.2 -> 4.1.4
Date: Mon, 03 Jul 2023 18:57:36 +0000
Message-ID: <240673.c1619011924@nixpkgs.nixlore.dev>
In-Reply-To: <240673@nixpkgs.nixlore.dev>
References: <240673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240673#issuecomment-1619011924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the extension switched from libcouchbase to a vendored [couchbase-cxx-client](https://github.com/couchbaselabs/couchbase-cxx-client). Which in turns [vendors many other libraries](https://github.com/couchbaselabs/couchbase-cxx-client/blob/7c5abb0523a6a377454fcecaea9003ce8f5b0274/cmake/ThirdPartyDependencies.cmake). That, in addition to obvious security concerns make the build take a full hour.

Proper update will require at least a partial replacement of the vendored dependencies with Nixpkgs packages. Patching CMake build scripts will be needed.
