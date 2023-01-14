From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delta: add missing check input, skip test on darwin
Date: Sat, 14 Jan 2023 23:48:01 +0000
Message-ID: <210767.rc1070455256@nixpkgs.nixlore.dev>
In-Reply-To: <210767.rc1070453935@nixpkgs.nixlore.dev>
References: <210767@nixpkgs.nixlore.dev> <210767.rc1070453935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210767#discussion_r1070455256
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/delta/default.nix b/pkgs/applications/version-management/delta/default.nix
> @@ -26,12 +27,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
>    postInstall = ''
>      installShellCompletion --bash --name delta.bash etc/completion/completion.bash
>      installShellCompletion --zsh --name _delta etc/completion/completion.zsh
>      installShellCompletion --fish --name delta.fish etc/completion/completion.fish
>    '';
>  
> +  checkFlags = lib.optional stdenv.isDarwin [

Thanks, fixed.
