From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 10 Jan 2023 08:30:59 +0000
Message-ID: <208379.c1376898847@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1376898847
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I just stumbled over a fundamental problem with the dual approach, i.e. dependency resolution can break, my particular problem right now is that the Plots in this branch depends on Latexify 0.15.17 while SymPy from my personal env pulls in Latexify 0.15.18 which leads to a collision. Maybe the better solution for now would be to only support the generated env to ensure a coherent environment, the downside would be that we do not have the binary cache :(.

Right now I've used the [Package directories](https://docs.julialang.org/en/v1/manual/code-loading/#Package-directories) approach to code loading for simplicity and to mimic the approach used by the libraries coming with the compiler. To avoid collisions we may have to switch to the "Project-environments" one. I've never used it in a stacked way, but from the documentation it should work.
