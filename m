From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Sat, 16 Sep 2023 15:33:01 +0000
Message-ID: <255077.c1722254611@nixpkgs.nixlore.dev>
In-Reply-To: <255077@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#issuecomment-1722254611
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acairncross by adding cxxstandard to 17 to abseil, compilation succeeds.
I am in favor of this change, it's weird, because protobuf is on c++14, but updating to latest protobuf is needed for mmcv fix and all the dependents. (@benxiao tried to fix mmcv but we ran into protobuf version incompatibilities).

@jcwchen let me know if you are against it, but I vote for proceeding with c++17.

(btw in the build failures, the mmcv failure is expected, it's missing a pybind11 dependency).
