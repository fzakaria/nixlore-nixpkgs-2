From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstxtns-utils: init at 0.0.3
Date: Thu, 04 Mar 2021 23:56:02 +0000
Message-ID: <115151.rc587922605@nixpkgs.nixlore.dev>
In-Reply-To: <115151.rc587916315@nixpkgs.nixlore.dev>
References: <115151@nixpkgs.nixlore.dev> <115151.rc587916315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115151#discussion_r587922605
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/zstxtns-utils/default.nix b/pkgs/tools/text/zstxtns-utils/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/zstxtns-merge --prefix PATH ":" "${lib.makeBinPath [coreutils gnugrep moreutils]}"
> +    wrapProgram $out/bin/zstxtns-unmerge --prefix PATH ":" "${lib.makeBinPath [coreutils gnugrep]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "utilities to deal with text based name service databases";

ok, this utility is so small that it has no *real* homepage, but I can link the main page...
