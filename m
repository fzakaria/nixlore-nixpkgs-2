From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 05 Jul 2023 15:37:08 +0000
Message-ID: <201562.rc1253295363@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1054991736@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1054991736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253295363
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DOSQUERY_VERSION=${version}"
> +    "-DOSQUERY_OPENSSL_ARCHIVE_PATH=${opensslArchive}"
> +  ];
> +
> +  postFixup = ''
> +    patchelf --set-rpath "${lib.makeLibraryPath buildInputs }:$(patchelf --print-rpath $out/bin/osqueryd)" "$out/bin/osqueryd"

I agree it would be better to let the stdenv doing it for us. 
However @jdbaldry tried to do it and it didn't work out of the box. I don't think manually patching the binary is a big issue and we could improve this build later, without any breaking changes.
So, I would propose to tolerate this minor issue.
