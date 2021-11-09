From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terranix: use wrapProgram on terranix-doc-json
Date: Tue, 09 Nov 2021 19:36:04 +0000
Message-ID: <145231.rc745950959@nixpkgs.nixlore.dev>
In-Reply-To: <145231.rc745950124@nixpkgs.nixlore.dev>
References: <145231@nixpkgs.nixlore.dev> <145231.rc745950124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145231#discussion_r745950959
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terranix/default.nix b/pkgs/applications/networking/cluster/terranix/default.nix
> @@ -11,20 +11,14 @@ stdenv.mkDerivation rec {
> [...]
> -    cat <<EOF>$wrapper
> -    #!/usr/bin/env bash
> -    export PATH=$PATH:${jq}/bin:${nix}/bin
> -    $out/bin/.wrapper_terranix-doc-json "\$@"
> -    EOF
> -    chmod +x $wrapper
> +    wrapProgram $out/bin/terranix-doc-json \
> +      --prefix PATH : ${lib.makeBinPath [jq nix]}

Oops, my fault for not using Emacs to do this PR :sweat_smile: .
