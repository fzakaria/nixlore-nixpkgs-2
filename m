From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password: 1.12.2 -> 2.0.0
Date: Tue, 29 Mar 2022 23:36:31 +0000
Message-ID: <165321.rc837992408@nixpkgs.nixlore.dev>
In-Reply-To: <165321.rc837215688@nixpkgs.nixlore.dev>
References: <165321@nixpkgs.nixlore.dev> <165321.rc837215688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165321#discussion_r837992408
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -32,25 +42,27 @@ stdenv.mkDerivation rec {
> [...]
> -    install -D op $out/bin/op
> +    install -D ${mainProgram} $out/bin/${mainProgram}
> +    runHook postInstall
>    '';
> 
> -  dontStrip = stdenv.isDarwin;
> +  postInstall = "installShellCompletion --cmd ${mainProgram}" + lib.concatMapStrings
> +    (s: " --${s} <($out/bin/${mainProgram} completion ${s})") [ "bash" "fish" "zsh" ];

Also done in https://github.com/NixOS/nixpkgs/pull/166339.
