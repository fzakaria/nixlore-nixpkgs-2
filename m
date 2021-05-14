From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foliate: init at 2.6.3
Date: Fri, 14 May 2021 17:15:35 +0000
Message-ID: <119001.rc632677696@nixpkgs.nixlore.dev>
In-Reply-To: <119001.patch.ba0e427274a5@nixpkgs.nixlore.dev>
References: <119001@nixpkgs.nixlore.dev> <119001.patch.ba0e427274a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119001#discussion_r632677696
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [ meson ninja python3 wrapGAppsHook ];
> +
> +  postPatch = ''
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';
> +
> +  postFixup = ''
> +    echo "fixing wrapper"

It is not good to pollute the stdout with those messages.

I love Gutenberg debugging, but it should not to be in production code.
