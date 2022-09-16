From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-watch, stdenv: resolve aarch64-darwin objc redefinition errors
Date: Fri, 16 Sep 2022 15:17:22 +0000
Message-ID: <191235.rc973137952@nixpkgs.nixlore.dev>
In-Reply-To: <191235.rc972943718@nixpkgs.nixlore.dev>
References: <191235@nixpkgs.nixlore.dev> <191235.rc972943718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191235#discussion_r973137952
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
> @@ -1,4 +1,4 @@
> -{ frameworks, libs, libobjc, Libsystem, libnetwork }: with frameworks; with libs;

I also prefer the explicitness, but we actually cannot add the `Libsystem` dependency, because `cc-wrapper` adds the C++ standard library after these dependencies, and both `libc++` and `libstdc++` require `libc` to come after them. I wrote a little bit more about this in https://github.com/NixOS/nixpkgs/pull/185569#issuecomment-1234959249.

Good idea about keeping the authorship intact. I'll try to do this and move the `Libsystem` parameter cleanup into its own commit.
