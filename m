From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Mon, 09 Jan 2023 00:02:05 +0000
Message-ID: <209620.rc1064224307@nixpkgs.nixlore.dev>
In-Reply-To: <209620.rc1064186642@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev> <209620.rc1064186642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#discussion_r1064224307
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
> @@ -36,17 +27,51 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  solutions.default = {
> +    scripts = [
> +      "bin/aaxtomp3"
> +      "bin/interactiveaaxtomp3"
> +    ];
> +    interpreter = "${bash}/bin/bash";

I have been told not to use `runtimeShell`, when the upstream asks for `bash`; but if that is incorrect, happy to change it.
