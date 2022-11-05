From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:08:57 +0000
Message-ID: <189977.rc1014727305@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1011810808@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1011810808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014727305
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swift-driver/patches/disable-catalyst.patch b/pkgs/development/compilers/swift/swift-driver/patches/disable-catalyst.patch
> @@ -0,0 +1,17 @@
> [...]
> +@@ -297,11 +297,7 @@ public final class DarwinToolchain: Toolchain {
> +                                                debugDescription: "Malformed version string")
> +       }
> +       self.version = version
> +-      if self.canonicalName.hasPrefix("macosx") {
> +-        self.versionMap = try keyedContainer.decode(VersionMap.self, forKey: .versionMap)
> +-      } else {
> +         self.versionMap = VersionMap()

That's right. I tried to avoid unnecessary whitespace changes in the diffs to keep them small.
