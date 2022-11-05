From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:05:45 +0000
Message-ID: <189977.rc1014727007@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1011743033@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1011743033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014727007
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/libdispatch/disable-swift-overlay.patch b/pkgs/development/compilers/swift/libdispatch/disable-swift-overlay.patch
> @@ -0,0 +1,35 @@
> +Enabling Swift support is normally intended for building an overlay for a

`ENABLE_SWIFT` simply enables Swift support. The trouble is that it messes up the installation compared to a build with no Swift support for some reason. This patch fixes that so the same build can be used with and without Swift.
