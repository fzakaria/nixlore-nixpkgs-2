From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: load kwayland-integration plugin
Date: Sun, 26 Sep 2021 15:29:13 +0000
Message-ID: <139537.rc716220731@nixpkgs.nixlore.dev>
In-Reply-To: <139537.rc716213250@nixpkgs.nixlore.dev>
References: <139537@nixpkgs.nixlore.dev> <139537.rc716213250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139537#discussion_r716220731
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kwindowsystem/default.nix b/pkgs/development/libraries/kde-frameworks/kwindowsystem/default.nix
> @@ -10,11 +10,5 @@ mkDerivation {
>    nativeBuildInputs = [ extra-cmake-modules ];
>    buildInputs = [ libpthreadstubs libXdmcp qttools qtx11extras ];
>    propagatedBuildInputs = [ qtbase ];
> -  patches = [
> -    ./0001-platform-plugins-path.patch

> Might be possible by finding out what parts of `kwindowmanager` it depends on exactly and splitting that into a separate output

It is pretty much monolithic

> Or maybe it would be possible to set something up with env variables in the NixOS module?

Well, it is possible to introduce new env variable in plasma5 nixos module, but this doesn't solve impurity, as environment needs to be propagated :D
