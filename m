From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxfer: init at 1.1.7
Date: Sat, 31 Dec 2022 01:49:37 +0000
Message-ID: <208338.rc1059565951@nixpkgs.nixlore.dev>
In-Reply-To: <208338.rc1059488485@nixpkgs.nixlore.dev>
References: <208338@nixpkgs.nixlore.dev> <208338.rc1059488485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208338#discussion_r1059565951
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/zxfer/default.nix b/pkgs/applications/system/zxfer/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  installPhase = ''
> +    installManPage zxfer.1m zxfer.8
> +    install -Dm755 ${pname} -t $out/bin/
> +    wrapProgram $out/bin/${pname} --prefix PATH : ${lib.makeBinPath [
> +      coreutils
> +      gawk
> +      gnugrep
> +      gnused

> waiting on consensus from https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1059488315

EDIT: is GNU awk not a "gnu tool"?
