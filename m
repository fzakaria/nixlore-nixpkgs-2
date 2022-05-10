From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: fix Darwin build
Date: Tue, 10 May 2022 06:36:43 +0000
Message-ID: <168173.c1121987176@nixpkgs.nixlore.dev>
In-Reply-To: <168173@nixpkgs.nixlore.dev>
References: <168173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168173#issuecomment-1121987176
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this, @Gaelan, and apologies that this wasn't caught earlier. This is my first contribution to nixpkgs, if there is anything I could do better in the future to ensure cross-platform stability and avoid breaking changes on systems I do not have access to, please let me know :pray:

Mind including the `/build/source/build/CMakeFiles/CMakeOutput.log` for inspection, that would be helpful.

First things that come to my mind:

* Could #168169 already have broken the build?
* Should the [`./0001-apple-cmake.patch`](https://github.com/NixOS/nixpkgs/pull/168173/files#diff-42e5fe038cc196f02aa39302b8687810c3362c8cb74253b00dc4e9c63e02a4c0) be only applied on Darwin? It shouldn't affect how CMake runs on Linux, but who knows…
