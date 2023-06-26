From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-twirp_typescript: updated to latest (last) version
Date: Mon, 26 Jun 2023 13:25:37 +0000
Message-ID: <198269.c1607472668@nixpkgs.nixlore.dev>
In-Reply-To: <198269@nixpkgs.nixlore.dev>
References: <198269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198269#issuecomment-1607472668
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so my approach to doing this is just not specifying a `platforms` attribute. In my case I usually only have access to a `x86_64-linux` host if it builds and works fine there I open a PR and if the ci tells me the build breaks on f.e. aarch64-darwin I just exclude it with limiting platforms or marking it as broken. You should mark it as broken if it is a package that's supposed to work on $plaform and limit the platforms to exclude the platform otherwise. 

With go packages you can usually be fairly certain that they build fine on any platform.
