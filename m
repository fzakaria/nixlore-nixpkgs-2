From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 06 Sep 2022 11:04:18 +0000
Message-ID: <189977.rc963572722@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc963530019@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc963530019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r963572722
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -0,0 +1,555 @@
> [...]
> +      "macos" = "macosx";
> +      "ios" = "iphoneos";
> +      #iphonesimulator
> +      #appletvos
> +      #appletvsimulator
> +      #watchos
> +      #watchsimulator
> +    }.${targetPlatform.darwinPlatform}

Hmm, I'm not sure that'd even build. Isn't an error at evaluation time better in this case?

It looks like we do have some iOS target support, but I didn't actually test it. Other than that, this set is already broader than what we support in Nixpkgs.
