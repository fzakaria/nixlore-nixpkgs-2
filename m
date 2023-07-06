From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 06 Jul 2023 07:18:24 +0000
Message-ID: <201562.rc1254035758@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1054991659@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1054991659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1254035758
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  # For explanation of these deletions, refer to the ./Use-locale.h-instead-of-removed-xlocale.h-header.patch file.
> +  preConfigure = ''
> +    find libraries/cmake/source -name 'config.h' -exec sed -i '/#define HAVE_XLOCALE_H 1/d' {} \;
> +  '';
> +
> +  cmakeFlags = [
> +    "-DOSQUERY_VERSION=${version}"
> +    "-DOSQUERY_OPENSSL_ARCHIVE_PATH=${opensslArchive}"

Duplicated questions. See here: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253286894
