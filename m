From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: old -> 10.0.5
Date: Thu, 03 Aug 2023 07:33:40 +0000
Message-ID: <237892.c1663441668@nixpkgs.nixlore.dev>
In-Reply-To: <237892@nixpkgs.nixlore.dev>
References: <237892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892#issuecomment-1663441668
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have replaced `makeWrapper` with `makeBinaryWrapper`, but currently this package is not darwin-compatible, because it explicitly fetches sources that are made for Linux (although this is pretty easy to fix).

The reason there is a distinction is that Pharo needs to bootstrap itself (Pharo is written in Pharo), and to do so without an available VM the CI provides a translation of the Pharo VM in C; and their translation is target-specific, AFAIK.
