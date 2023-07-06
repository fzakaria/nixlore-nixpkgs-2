From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 19:50:16 +0000
Message-ID: <241741.c1624227485@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1624227485
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear Nix maintainers, please have a look at https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653 which I typed up just now, and proposes to enhance the zig build system in order to help Nix and other systems. The idea is that you would make this change:

```diff
-zig build -Drelease-safe -Dcpu=baseline $zigBuildFlags
+zig build --release --prefer-safe --override-host-cpu baseline $zigBuildFlags
```

The `-D` options are provided by upstream applications, and so `-Drelease-safe` or `-Dcpu` might not actually exist for every application that you want to package. By contrast, these proposed alternative flags would always communicate Nix's intent correctly and so they would work for every application.

If you like this proposal, then I will move forward with it, and make sure it is available in the upcoming Zig 0.11.0 release.

There is another problem to solve, which has to do with Zig applications that fetch external dependencies in order to build. Such dependencies should be provided by nix, when building a nix package. I do not have a proposed solution to this problem yet, but let us work together on that in the future. I suggest that we focus on these other CLI arguments first and then go from there.
