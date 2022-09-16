From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-watch, stdenv: resolve aarch64-darwin objc redefinition errors
Date: Fri, 16 Sep 2022 12:19:37 +0000
Message-ID: <191235.rc972963836@nixpkgs.nixlore.dev>
In-Reply-To: <191235.rc972943718@nixpkgs.nixlore.dev>
References: <191235@nixpkgs.nixlore.dev> <191235.rc972943718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191235#discussion_r972963836
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
> @@ -1,4 +1,4 @@
> -{ frameworks, libs, libobjc, Libsystem, libnetwork }: with frameworks; with libs;

This is just an unused parameter, and actually something @tjni added to the commit, I think. I didn't notice it.

As for why not depend on libsystem (instead of xpc), I didn't see any use for something depending on libsystem at all? Isn't it already part of stdenv? I haven't seen any problems leaving it out, but also have not been building much beyond swift and mpv.
