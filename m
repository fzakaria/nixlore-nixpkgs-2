From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: add test
Date: Mon, 17 Jan 2022 11:49:42 +0000
Message-ID: <155362.rc785907777@nixpkgs.nixlore.dev>
In-Reply-To: <155362.patch.ce00fa6d26ec@nixpkgs.nixlore.dev>
References: <155362@nixpkgs.nixlore.dev> <155362.patch.ce00fa6d26ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155362#discussion_r785907777
X-GitHub-Login: Synthetica9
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

```suggestion
        ${dash}/bin/dash -c 'echo "Hello World!" > $out/success'
```

Might as well use shell redirection from within dash
