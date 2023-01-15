From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Sun, 15 Jan 2023 09:55:48 +0000
Message-ID: <210477.rc1070547785@nixpkgs.nixlore.dev>
In-Reply-To: <210477.patch.70fc129915e1@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.patch.70fc129915e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1070547785
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/image-editor/default.nix b/pkgs/desktops/deepin/library/image-editor/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    substituteInPlace libimageviewer/CMakeLists.txt --replace '/usr' '$out'
> +    substituteInPlace libimagevisualresult/CMakeLists.txt --replace '/usr' '$out'
> +  '';
> +
> +  nativeBuildInputs = [ cmake pkg-config qttools wrapQtAppsHook ];
> +
> +  buildInputs = [
> +    dtk

I am not sure that `buildInputs` can contain a nested list. Do you know if this possibility is documented somewhere?
