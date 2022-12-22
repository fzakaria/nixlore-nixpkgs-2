From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 22 Dec 2022 01:14:33 +0000
Message-ID: <201562.rc1054992238@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1054991736@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1054991736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054992238
X-GitHub-Login: RaitoBezarius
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

BTW, why is this needed at all? I think Nix should do it for you? Did you meant `propagatedBuildInputs` in fact somewhere?
