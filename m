From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bareos: 17.2.7 -> 20.0.3
Date: Thu, 07 Oct 2021 20:05:20 +0000
Message-ID: <140834.rc724494542@nixpkgs.nixlore.dev>
In-Reply-To: <140834.patch.50f21b25dca3@nixpkgs.nixlore.dev>
References: <140834@nixpkgs.nixlore.dev> <140834.patch.50f21b25dca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140834#discussion_r724494542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bareos/default.nix b/pkgs/tools/backup/bareos/default.nix
> @@ -1,82 +1,106 @@
> [...]
> -    ++ optional (lzo != null) "--with-lzo=${lzo}"
> -    ++ optional (jansson != null) "--with-jansson=${jansson}"
> -    ++ optional (acl != null) "--enable-acl"
> -    ++ optional (glusterfs != null) "--with-glusterfs=${glusterfs}"
> -    ++ optional (libceph != null) "--with-cephfs=${libceph}";
> +    substituteInPlace core/src/plugins/dird/python/CMakeLists.txt --replace 'DESTINATION ''${Python3_SITELIB}' "DESTINATION $out/lib/python${pythonMajMin}/site-packages"
> +    substituteInPlace core/src/plugins/stored/python/CMakeLists.txt --replace 'DESTINATION ''${Python3_SITELIB}' "DESTINATION $out/lib/python${pythonMajMin}/site-packages"
> +    substituteInPlace core/src/plugins/filed/python/CMakeLists.txt --replace 'DESTINATION ''${Python3_SITELIB}' "DESTINATION $out/lib/python${pythonMajMin}/site-packages"

Lets use a bash ``for file in ....; do ....; done`` loop.
