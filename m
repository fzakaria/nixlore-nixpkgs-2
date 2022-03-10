From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: 1.50.4 -> 1.50.5
Date: Thu, 10 Mar 2022 16:24:34 +0000
Message-ID: <163517.rc823910256@nixpkgs.nixlore.dev>
In-Reply-To: <163517.patch.b9d521ebe520@nixpkgs.nixlore.dev>
References: <163517@nixpkgs.nixlore.dev> <163517.patch.b9d521ebe520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163517#discussion_r823910256
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -75,6 +75,8 @@ stdenv.mkDerivation rec {
>      "-Dintrospection=${if withIntrospection then "enabled" else "disabled"}"
>    ] ++ lib.optionals (!x11Support) [
>      "-Dxft=disabled" # only works with x11
> +  ] ++ lib.optionals withDocs [
> +    "-Ddatadir=${placeholder "devdoc"}"

I do not really like changing the whole `datadir`, since it can potentially contain other stuff in the future.
