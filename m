From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] chia: init at 1.1.5
Date: Wed, 19 May 2021 19:38:03 +0000
Message-ID: <122324.rc635531769@nixpkgs.nixlore.dev>
In-Reply-To: <122324.patch.4a862c8ce1dc@nixpkgs.nixlore.dev>
References: <122324@nixpkgs.nixlore.dev> <122324.patch.4a862c8ce1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122324#discussion_r635531769
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blspy/dont_fetch_dependencies.patch b/pkgs/development/python-modules/blspy/dont_fetch_dependencies.patch
> @@ -0,0 +1,38 @@
> [...]
> ++++ b/python-bindings/CMakeLists.txt
> +@@ -6,8 +6,7 @@ include(FetchContent)
> + 
> + FetchContent_Declare(
> +   pybind11
> +-  GIT_REPOSITORY https://github.com/pybind/pybind11.git
> +-  GIT_TAG        v2.6.2
> ++  SOURCE_DIR @pybind11_src@

these patches will probably be a pain to maintain. Probably would be a good idea to ask upstream to allow for `pkg-config` to be added to allow for easy detection of installed libraries.

However, this shouldn't block the PR.
