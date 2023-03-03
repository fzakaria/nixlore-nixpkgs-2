From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Fri, 03 Mar 2023 17:37:16 +0000
Message-ID: <205299.rc1124804302@nixpkgs.nixlore.dev>
In-Reply-To: <205299.patch.20b50b7a8f85@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev> <205299.patch.20b50b7a8f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#discussion_r1124804302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -51,16 +53,24 @@ stdenv.mkDerivation rec {
>        find $GRADLE_USER_HOME/caches/modules-2 -type f -regex '.*\.\(jar\|pom\)' \
>          | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/''${\($5 =~ s/-jvm//r)}" #e' \
>          | sh
> +      mv $out/com/tobiasdiez/easybind/2.2.1-20230117.075740-16 $out/com/tobiasdiez/easybind/2.2.1-SNAPSHOT

Maybe we should move this into a variable to prevent easy errors in the future
