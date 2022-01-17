From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: add test
Date: Mon, 17 Jan 2022 12:38:00 +0000
Message-ID: <155362.rc785963364@nixpkgs.nixlore.dev>
In-Reply-To: <155362.rc785907777@nixpkgs.nixlore.dev>
References: <155362@nixpkgs.nixlore.dev> <155362.rc785907777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155362#discussion_r785963364
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/dash/default.nix b/pkgs/shells/dash/default.nix
> @@ -52,5 +54,13 @@ stdenv.mkDerivation rec {
>  
>    passthru = {
>      shellPath = "/bin/dash";
> +    tests = {
> +      "execute-simple-command" = runCommand "${pname}-execute-simple-command" { } ''
> +        mkdir $out
> +        ${dash}/bin/dash -c 'echo "Hello World!"' > $out/success

Might as well :)
