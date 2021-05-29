From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: preload jemalloc
Date: Sat, 29 May 2021 09:43:24 +0000
Message-ID: <124566.c850805236@nixpkgs.nixlore.dev>
In-Reply-To: <124566@nixpkgs.nixlore.dev>
References: <124566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124566#issuecomment-850805236
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what Daniel Micay has to say about jemalloc: https://lists.torproject.org/pipermail/tor-dev/2019-August/013990.html

> [...] I've made some substantial contributions to jemalloc upstream and wrote the integration into Rust. I'm deeply familiar with the design choices and implementation of jemalloc. Those design choices lead to having a memory allocator that's extremely friendly to exploitation. [...] It makes exploitation significantly easier overall than the traditional dlmalloc style design.

I'm not sure how relevant that is to using it as malloc for the Python interpreter. However, matrix-synapse is directly exposed to the internet, so it might be worth taking that into consideration.
