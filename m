From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: add GSettings schemas path
Date: Mon, 15 Aug 2022 08:25:10 +0000
Message-ID: <185019.rc945519250@nixpkgs.nixlore.dev>
In-Reply-To: <185019.rc945460352@nixpkgs.nixlore.dev>
References: <185019@nixpkgs.nixlore.dev> <185019.rc945460352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185019#discussion_r945519250
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -121,6 +124,7 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/bin/JabRef \
>        --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
>        --set JAVA_HOME "${jdk}" \
> +      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \

I am just worried that `gtk3` is too heavy of a dependency.

I see that `gtk3` propagates `gsettings-desktop-schemas`. Could you try that?

I don't have a Linux box to try myself.
