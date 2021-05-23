From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Sun, 23 May 2021 05:30:48 +0000
Message-ID: <123298.rc637489753@nixpkgs.nixlore.dev>
In-Reply-To: <123298.rc633784791@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev> <123298.rc633784791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#discussion_r637489753
X-GitHub-Login: veprbl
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

Added the comment
