From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Sat, 19 Mar 2022 00:07:00 +0000
Message-ID: <157178.rc830411239@nixpkgs.nixlore.dev>
In-Reply-To: <157178.rc830407116@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev> <157178.rc830407116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#discussion_r830411239
X-GitHub-Login: lorenz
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

I know, I initially flipped that. But what this does is statically link object files from another package which is not really wanted here.
