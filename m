From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace -DCMAKE_BUILD_TYPE in cmakeFlags with cmakeBuildType
Date: Thu, 20 Jul 2023 15:42:54 +0000
Message-ID: <244391.rc1269653780@nixpkgs.nixlore.dev>
In-Reply-To: <244391.patch.1888b65bae0c@nixpkgs.nixlore.dev>
References: <244391@nixpkgs.nixlore.dev> <244391.patch.1888b65bae0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244391#discussion_r1269653780
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/phonon/backends/gstreamer.nix b/pkgs/development/libraries/phonon/backends/gstreamer.nix
> @@ -67,7 +58,13 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://phonon.kde.org/";
> +    description = "GStreamer backend for Phonon";
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ttuegel ];
> +    license = licenses.lgpl21;
> +  };

Ah, I see you _moved_ meta. IMHO it's a good idea to keep commits strictly on topic and not do unrelated refactoring.
