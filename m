From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Tue, 17 Aug 2021 22:21:06 +0000
Message-ID: <127932.rc690762618@nixpkgs.nixlore.dev>
In-Reply-To: <127932.rc681925798@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.rc681925798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r690762618
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4066,7 +4066,19 @@ in
> [...]
> +  dmd_2_95 = callPackage ../development/compilers/dmd
> +  { version = "2.095.1";
> +    inherit (darwin.apple_sdk.frameworks) Foundation;
> +  };
> +  dmd_2_96 = callPackage ../development/compilers/dmd
> +  { version = "2.096.1";
> +    inherit (darwin.apple_sdk.frameworks) Foundation;
> +  };

I disagree. First off, we are talking about a compiler. It is common to have to compile some codebase with older compilers in just about any language. We do not want to require everyone with a bit outdated D codebase to make their own overloads. See https://forum.dlang.org/post/ecgwqlnepjqpjvixdypn@forum.dlang.org

Second, I think this scheme might even reduce the maintenance burden in the long run. There are already some D projects in Nixpkgs, such as the Tilix terminal emulator, and there may be more in the future. Without this scheme we have to either:
-always update them when they stop compiling with newer compilers, or
-have them to use their own compiler overloads, which taken together are harder to maintain and slower to build than a common versioning scheme.

I'm open to discussing the detail though - how many older versions we should have and how big stride between them.
