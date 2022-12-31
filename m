From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use nativeBuildInputs with runCommand instead of inlining
Date: Sat, 31 Dec 2022 04:15:28 +0000
Message-ID: <207915.rc1059581643@nixpkgs.nixlore.dev>
In-Reply-To: <207915.rc1057612673@nixpkgs.nixlore.dev>
References: <207915@nixpkgs.nixlore.dev> <207915.rc1057612673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207915#discussion_r1059581643
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -153,16 +157,20 @@ in rec {
>    # Convert options.json into an XML file.
>    # The actual generation of the xml file is done in nix purely for the convenience
>    # of not having to generate the xml some other way
> -  optionsXML = pkgs.runCommand "options.xml" {} ''
> +  optionsXML = pkgs.runCommand "options.xml" {
> +    nativeBuildInputs = [ pkgs.nix.out ];

Would a short comment be better (e.g. `nativeBuildInputs uses the dev output, when we only need the binaries`), instead of pulling in the dev output needlessly?
