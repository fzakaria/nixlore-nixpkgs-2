From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Mon, 17 May 2021 18:54:10 +0000
Message-ID: <123298.rc633784791@nixpkgs.nixlore.dev>
In-Reply-To: <123298.patch.61e49ba58b48@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev> <123298.patch.61e49ba58b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#discussion_r633784791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -143,6 +173,10 @@ stdenv.mkDerivation rec {
>    ]) ++ lib.optionals stdenv.isDarwin [
>      libedit
>      readline
> +    # pull a header that contains a definition of proc_pid_rusage
> +    (runCommandNoCC "${pname}_headers" {} ''

Why not add the whole `sdk`?
