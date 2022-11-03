From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpmcore: patch trustedprefixes
Date: Thu, 03 Nov 2022 13:36:17 +0000
Message-ID: <191822.rc1012909510@nixpkgs.nixlore.dev>
In-Reply-To: <191822.rc1012683377@nixpkgs.nixlore.dev>
References: <191822@nixpkgs.nixlore.dev> <191822.rc1012683377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191822#discussion_r1012909510
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kpmcore/default.nix b/pkgs/development/libraries/kpmcore/default.nix
> @@ -29,6 +29,10 @@ stdenv.mkDerivation rec {
>    preConfigure = ''
>      substituteInPlace src/util/CMakeLists.txt \
>        --replace \$\{POLKITQT-1_POLICY_FILES_INSTALL_DIR\} $out/share/polkit-1/actions
> +    substituteInPlace src/backend/corebackend.cpp \
> +      --replace /usr/share/polkit-1/actions/org.kde.kpmcore.externalcommand.policy $out/share/polkit-1/actions/org.kde.kpmcore.externalcommand.policy
> +    substituteInPlace src/util/externalcommandhelper.cpp \
> +      --replace "(trustedPrefixes.find(prefix.path()) == trustedPrefixes.end())" "(!prefix.path().startsWith(QStringLiteral(\"/nix/store\")) && !prefix.path().startsWith(QStringLiteral(\"/run/current-system/sw\")))"

Unfortunately only allowing `/run/current-system` does not work. Not sure how big of a security concern it is though given that trusted prefixes are a recent addition, and root permissions are still needed to actually modify partitions
