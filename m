From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: build with c++14
Date: Mon, 18 Sep 2023 10:53:44 +0000
Message-ID: <255844.r1630769208@nixpkgs.nixlore.dev>
In-Reply-To: <255844@nixpkgs.nixlore.dev>
References: <255844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255844#pullrequestreview-1630769208
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not a good idea because you will also have to build `abseil-cpp` with c++14, and since that is a propagated input you will also have to build all reverse dependencies that make use of abseil  in c++14 mode. Many of those don't even support c++14 any more.

The readme simply makes a poor statement there, it should really say c++14 or later, c++ goes to great lengths to preserve backwards compatibility after all.
