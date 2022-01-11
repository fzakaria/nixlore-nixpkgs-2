From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: remove
Date: Tue, 11 Jan 2022 20:46:57 +0000
Message-ID: <105951.c1010346775@nixpkgs.nixlore.dev>
In-Reply-To: <105951@nixpkgs.nixlore.dev>
References: <105951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105951#issuecomment-1010346775
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, they version control their testdata, which adds like 70MB, which is like 1/2 the checkout size.

I asked if they could use lfs for testdata in https://github.com/microsoft/onnxruntime/issues/5967.

Also, they really need to be following cmake best practices for dependency management. For example https://github.com/microsoft/onnxruntime/blob/master/cmake/external/eigen.cmake should really be using something like `find_package` to find the eigen dependency; instead of expecting another `eigen_SOURCE_PATH` to just point to it. Which was part of https://github.com/microsoft/onnxruntime/issues/5966
