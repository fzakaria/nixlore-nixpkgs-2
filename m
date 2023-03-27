From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Mon, 27 Mar 2023 00:28:17 +0000
Message-ID: <221862.rc1148683288@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1147434848@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1147434848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1148683288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +  hunspellTargetDirs = "$out/opt/Pulsar/resources/app.asar.unpacked/node_modules/spellchecker/vendor/hunspell_dictionaries";
> +  hunspellCopyCommands = lib.concatMapStringsSep "\n" (lang: "cp -r ${lang}/* ${hunspellTargetDirs};") hunspellDirs;
> +in
> +stdenv.mkDerivation rec {
> +  inherit pname version;
> +
> +  src = with sourcesPath; fetchzip {
> +    url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${tarname}";

Who would want to reuse this?
Right now I can't just click on the link to look things up on my own and make reviews more meaningful and faster.
