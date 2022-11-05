From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:15:50 +0000
Message-ID: <189977.rc1014727893@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1011826145@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1011826145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014727893
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/patches/disable-sandbox.patch b/pkgs/development/compilers/swift/swiftpm/patches/disable-sandbox.patch
> @@ -0,0 +1,21 @@
> [...]
> +--- a/Sources/Basics/Sandbox.swift
> ++++ b/Sources/Basics/Sandbox.swift
> +@@ -30,12 +30,14 @@ public enum Sandbox {
> +         readOnlyDirectories: [AbsolutePath] = []
> +     ) -> [String] {
> +         #if os(macOS)
> ++        let env = ProcessInfo.processInfo.environment
> ++        if env["NIX_BUILD_TOP"] == nil || env["IN_NIX_SHELL"] != nil {

Nix uses its own sandboxing for builds, and that causes these calls to fail.

A Nix shell never has the Nix sandbox setup, I believe? Or are there situations where a Nix shell does have a sandbox?
