From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Sun, 17 Sep 2023 22:41:36 +0000
Message-ID: <255077.c1722586265@nixpkgs.nixlore.dev>
In-Reply-To: <255077@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#issuecomment-1722586265
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, going with the C++ 17 version is fine.

I think part of the reason we need to compile with C++ 17 is because [abseil is compiled with C++ 17 by default](https://github.com/abseil/abseil-cpp/blob/20230125.3/CMake/AbseilDll.cmake#L605-L622), which causes it to use C++ 17 features. I don't really understand why we aren't needing to specify that protobuf also be compiled with C++ 17, or at least 14 despite [the protobuf docs saying it's necessary](https://github.com/protocolbuffers/protobuf/blob/v24.3/cmake/README.md?plain=1#L15-L17).

Incidentally, I guess what went wrong with the attempt to compile both onnx and abseil (using `cxxStandard`) with C++ 14 in ea847b43515182588e4e80220ec171c3ef3b8cd7 was that protobuf should have also been overridden to use the abseil compiled with C++ 14, although I'm not certain.
