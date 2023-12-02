From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sat, 02 Dec 2023 22:04:14 +0000
Message-ID: <228099.rc1412885150@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.0678bf439291@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.0678bf439291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1412885150
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glyphsets/default.nix b/pkgs/development/python-modules/glyphsets/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-Zp4VLJ9h6lkz7KOM7LWKAj7UX1KziLobzeT9Dosv5UU=";
> +  };
> +
> +  patches = [
> +    # Upstream has a needlessly strict version range for setuptools_scm,
> +    # our setuptools-scm is newer.
> +    ./0001-relax-setuptools-scm-dep.patch

Didn't `pythonRelaxDepsHook` work? If so, explain why or at least mention this in the comment as well. See also this:

https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/40
