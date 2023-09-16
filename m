From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Sat, 16 Sep 2023 07:46:01 +0000
Message-ID: <255077.c1722167409@nixpkgs.nixlore.dev>
In-Reply-To: <255077@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#issuecomment-1722167409
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked a bit and protobuf itself seems to be compiled with c++14
https://github.com/protocolbuffers/protobuf/blob/main/CMakeLists.txt#L187
the error pointed at seems to happen when one target is compiled with a different c++ version as the others.
https://github.com/abseil/abseil-cpp/blob/master/FAQ.md#what-is-abi-and-why-dont-you-recommend-using-a-pre-compiled-version-of-abseil
This is a little puzzling to me as all the c++ versions used here are 14.
