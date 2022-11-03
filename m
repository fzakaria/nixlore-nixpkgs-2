From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpmcore: patch trustedprefixes
Date: Thu, 03 Nov 2022 09:46:35 +0000
Message-ID: <191822.rc1012683377@nixpkgs.nixlore.dev>
In-Reply-To: <191822.patch.afe3ad49e5da@nixpkgs.nixlore.dev>
References: <191822@nixpkgs.nixlore.dev> <191822.patch.afe3ad49e5da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191822#discussion_r1012683377
X-GitHub-Login: oxalica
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

I prefer to create a patch file with description for this. It's not quite trivial.

Also isn't allowing everything in `/nix/store` insecure? For Nix, `allowed-users` are not necessary `trusted-users`. So there are some users can build things with nix-daemon but doesn't have root access.
I think we should only allow `/run/current-system` if it works. Privileged programs from desktop environments should be installed system-wide.
