From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Tue, 26 Jan 2021 08:56:05 +0000
Message-ID: <108063.rc564343903@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r564343903
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/minimal-manual.nix b/doc/minimal-manual.nix
> @@ -9,5 +9,7 @@ stdenv.mkDerivation rec {
>  
>    src = builtins.filterSource (path: type: type == "directory" || builtins.match ".*\.md" path == []) ./.;
>  
> -  builder = writeScript "${name}-builder" "${mmdoc}/bin/mmdoc -s $src $out";
> +  buildInputs = [gdb mmdoc];
> +
> +  builder = writeScript "${name}-builder" "${gdb}/bin/gdb ${mmdoc}/bin/mmdoc";

Just a reminder to remove gdb here in future..
