From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 10 Jan 2023 08:18:06 +0000
Message-ID: <208379.c1376885288@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1376885288
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I just stumbled over a fundamental problem with the dual approach, i.e. dependency resolution can break, my particular problem right now is that the Plots in this branch depends on Latexify 0.15.17 while SymPy from my personal env pulls in Latexify 0.15.18 which leads to a collision.
Maybe the better solution for now would be to only support the generated env to ensure a coherent environment, the downside would be that we do  not have the binary cache :(.
