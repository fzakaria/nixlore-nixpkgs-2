From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023-08-02
Date: Tue, 15 Aug 2023 00:42:08 +0000
Message-ID: <240543.c1678272999@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543#issuecomment-1678272999
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing more extensively how vcpkg behaves with the package, I noticed a problem: vcpkg has some runtime dependencies to build packages. For example, a package could need autoconf to be built, or perl, or other things. Even if we add them into the path of the vcpkg executable, it is the cmake executable being used by the user's project that is responsible to find those external programs.

I did some digging around in vcpkg's internals and I can see that `z_vcpkg_find_acquire_program_find_external` doing a normal cmake `find_program`, which ultimately fails if the package was not added the user's shell/flake shell.

I'm thinking right now that it might be reasonable to just leave it like that as other package managers also behave the same way. It's just not very user friendly.
