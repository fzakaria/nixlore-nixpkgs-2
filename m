From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.{shiboken,pyside}6: init at 6.5.0
Date: Thu, 11 May 2023 02:34:32 +0000
Message-ID: <230986.rc1190576858@nixpkgs.nixlore.dev>
In-Reply-To: <230986.rc1189874702@nixpkgs.nixlore.dev>
References: <230986@nixpkgs.nixlore.dev> <230986.rc1189874702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230986#discussion_r1190576858
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    url = "https://download.qt.io/official_releases/QtForPython/shiboken6/PySide6-${version}-src/pyside-setup-everywhere-src-${version}.tar.xz";
> +    sha256 = "sha256-bvU7KRJyZ+OBkX5vk5nOdg7cBkTNWDGYix3nLJ1YOrQ=";
> +  };
> +
> +  sourceRoot = "pyside-setup-everywhere-src-${lib.versions.majorMinor version}/sources/${pname}";
> +
> +  patches = [
> +    ./fix-include-qt-headers.patch

Just had a look into this, I don't think it's upstreamable because the logic involves matching paths against the Nix store. We're already using a similar patch for `shiboken2` already.
