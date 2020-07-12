From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpm-tools: Specify dependencies and wrap executables
Date: Sun, 12 Jul 2020 11:24:20 +0000
Message-ID: <92966.rc453303632@nixpkgs.nixlore.dev>
In-Reply-To: <92966.rc453297305@nixpkgs.nixlore.dev>
References: <92966@nixpkgs.nixlore.dev> <92966.rc453297305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92966#discussion_r453303632
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/bpm-tools/default.nix b/pkgs/tools/audio/bpm-tools/default.nix
> @@ -12,15 +22,18 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
>  
>    installFlags = [
>      "PREFIX=${placeholder "out"}"
>    ];
>  
> +  postFixup = ''
> +    wrapProgram $out/bin/bpm --prefix PATH : "${path}"

Correct. Resolved it.
