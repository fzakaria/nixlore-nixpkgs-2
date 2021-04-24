From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Sat, 24 Apr 2021 19:52:09 +0000
Message-ID: <119942.rc619701836@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r619701836
X-GitHub-Login: davidak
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

tests should be added in a separate file
maybe then this whole concept does not work anymore
