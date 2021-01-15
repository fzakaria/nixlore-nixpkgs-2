From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: support meta.broken as a string to explain why it's broken
Date: Fri, 15 Jan 2021 14:28:27 +0000
Message-ID: <109407.c760973574@nixpkgs.nixlore.dev>
In-Reply-To: <109407@nixpkgs.nixlore.dev>
References: <109407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407#issuecomment-760973574
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A question I'm not sure about is, what the `checkValidity` function should return for the `broken` attribute:

https://github.com/NixOS/nixpkgs/blob/2a9dc3f48d11517be25c4817c634fd6db22d1f81/pkgs/stdenv/generic/check-meta.nix#L273-L279

Is this supposed to be a `bool` which is used by tools to determine the state of a package or should this propagate the original attribute / message?

As this is the value that the derivation receives, it might break some tools when changed.
