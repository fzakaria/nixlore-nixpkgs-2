From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation doesn't support dot directories as src/srcs/sources
Date: Wed, 19 Jul 2023 15:12:27 +0000
Message-ID: <208615.c1642277552@nixpkgs.nixlore.dev>
In-Reply-To: <208615@nixpkgs.nixlore.dev>
References: <208615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208615#issuecomment-1642277552
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue attempting to package a Next.js (Node.js) application that was built outside of the Nix ecosystem. I wanted to use Nix's Docker tools to build an image, but use the traditional `npm build` process to build the software.

The build step outputs a `.next` directory, which contains the output. However, it's not present in the `src` as an input, despite being present in the input directory.

I ended up working around it, by executing the build step again, inside the Nix derivation but obviously, that takes up some time.
