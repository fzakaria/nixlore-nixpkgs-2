From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.protobuf: fix build after updating protobuf to 3.23.4
Date: Fri, 11 Aug 2023 12:18:27 +0000
Message-ID: <248231.c1674666632@nixpkgs.nixlore.dev>
In-Reply-To: <248231@nixpkgs.nixlore.dev>
References: <248231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248231#issuecomment-1674666632
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build with GCC because it forces c++14: https://github.com/protocolbuffers/protobuf/blob/2eee41224e2eac1aa4e8e8f4a28ff11748e49a41/python/setup.py#L373
This causes problems because `abseil-cpp` is built with c++17 on that platform, and that causes API differences. The best approach for this is probably to delete the linked line unless the used compiler defaults to c++11.
