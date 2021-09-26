From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: load kwayland-integration plugin
Date: Sun, 26 Sep 2021 14:34:05 +0000
Message-ID: <139537.rc716213250@nixpkgs.nixlore.dev>
In-Reply-To: <139537.patch.de5ffe51f6f6@nixpkgs.nixlore.dev>
References: <139537@nixpkgs.nixlore.dev> <139537.patch.de5ffe51f6f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139537#discussion_r716213250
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

We need to load `kwayland-integration` as `kwindowmanager` plugin, but `kwayland-integration` depends on `kwindowmanager`

I see no way here to make it pure
