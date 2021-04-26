From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 26 Apr 2021 12:51:08 +0000
Message-ID: <119942.rc620265197@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc619701836@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc619701836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r620265197
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -18,9 +18,16 @@ stdenv.mkDerivation rec {
> [...]
> +    changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${this.version}";
>      license = licenses.gpl3Plus;
>      maintainers = [ maintainers.eelco ];
>      platforms = platforms.all;
>    };
> -}
> +
> +  passthru.tests.run = runCommand "hello-test-run" {

This works just fine.
