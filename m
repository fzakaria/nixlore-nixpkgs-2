From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Wed, 02 Nov 2022 14:11:09 +0000
Message-ID: <189977.rc1011826145@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.ece9224c8a6e@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.ece9224c8a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1011826145
X-GitHub-Login: toonn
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

Why do we disable the sandbox for builds while enabling it for a Nix shell?
