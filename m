From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Tue, 28 Mar 2023 09:52:39 +0000
Message-ID: <221862.rc1150330624@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1147434848@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1147434848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1150330624
X-GitHub-Login: mkg20001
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

maybe for other pulsar versions, but then we can just give the generic function a fetchurl to keep it readable. (perhaps that's something for later, in case we need/want nightlies or such, but given the fact that it's pretty much rolling release it's not so necesarry)
