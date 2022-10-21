From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit: init at 3.2.0
Date: Fri, 21 Oct 2022 22:59:23 +0000
Message-ID: <172568.rc1002235730@nixpkgs.nixlore.dev>
In-Reply-To: <172568.patch.6f9deb8c82c1@nixpkgs.nixlore.dev>
References: <172568@nixpkgs.nixlore.dev> <172568.patch.6f9deb8c82c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172568#discussion_r1002235730
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/commit/default.nix b/pkgs/applications/editors/commit/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace src/re.sonny.Commit \
> +      --replace "/usr/bin/env -S gjs" ${gjs}/bin/gjs
> +  '';
> +
> +
> +  dontPatchShebangs = true;

Could you add a comment why this is needed?
