From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Fri, 18 Mar 2022 23:46:23 +0000
Message-ID: <157178.rc830407116@nixpkgs.nixlore.dev>
In-Reply-To: <157178.patch.bafc9b9ff83d@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev> <157178.patch.bafc9b9ff83d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#discussion_r830407116
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblinphone/use-normal-jsoncpp.patch b/pkgs/development/libraries/liblinphone/use-normal-jsoncpp.patch
> @@ -0,0 +1,57 @@
> [...]
> +--- a/src/CMakeLists.txt
> ++++ b/src/CMakeLists.txt
> +@@ -34,7 +34,7 @@ if (ENABLE_FLEXIAPI)
> + 	if (XCODE)
> + 		list(APPEND LINK_LIBS jsoncpp_static)
> + 	else()
> +-		list(APPEND LINK_LIBS jsoncpp_object)
> ++		list(APPEND LINK_LIBS jsoncpp)

The other alternative is re-enabling `BUILD_OBJECT_LIBS` in `jsoncpp`: https://github.com/austinbutler/nixpkgs/blob/8726b4987c4160f9f039ac475a88cad8d0eba1af/pkgs/development/libraries/jsoncpp/default.nix#L38

It was turned off in https://github.com/NixOS/nixpkgs/pull/102379, but I wonder if it's worth having compatibility issues that require patches like this.
