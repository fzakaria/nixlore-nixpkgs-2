From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-matrix: make patchable
Date: Fri, 12 Feb 2021 16:06:44 +0000
Message-ID: <112883.rc575331201@nixpkgs.nixlore.dev>
In-Reply-To: <112883.patch.dee2a85af89a@nixpkgs.nixlore.dev>
References: <112883@nixpkgs.nixlore.dev> <112883.patch.dee2a85af89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112883#discussion_r575331201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
> @@ -53,11 +53,11 @@ in buildPythonPackage {
> [...]
>  
> -    cp $src/contrib/matrix_upload.py $out/bin/matrix_upload
> -    cp $src/contrib/matrix_decrypt.py $out/bin/matrix_decrypt
> -    cp $src/contrib/matrix_sso_helper.py $out/bin/matrix_sso_helper
> +    cp contrib/matrix_upload.py $out/bin/matrix_upload
> +    cp contrib/matrix_decrypt.py $out/bin/matrix_decrypt
> +    cp contrib/matrix_sso_helper.py $out/bin/matrix_sso_helper
>      substituteInPlace $out/bin/matrix_upload \

Small nit: this is usually done in postPatch or before copying to out, not after.
