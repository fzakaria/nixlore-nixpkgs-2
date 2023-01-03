From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 03 Jan 2023 17:53:56 +0000
Message-ID: <208379.c1370062176@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1370062176
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that some packages like, e.g., `Gtk` expect to be able to connect to a frame buffer at build time. The suggested solution for those packages seems to be to use `xvfb-run`, see https://github.com/JuliaGraphics/Gtk.jl/issues/346. For that we need to change the compile line in the `buildPhase` from
`julia -e '...'` to `xvfb-run julia -e '...'`. To do that we have 3 options
1. Leave it to the package author to redefine the `buildPhase`
2. Define a switch or an environment variable like `NIX_JULIA_PRECMD` to easily add it.
3. Leave `xvfb-run` in for all packages. It looks like it does no harm when not needed.

I'm leaning for 2. as it seems the most flexible.
