From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Sun, 14 Nov 2021 17:03:05 +0000
Message-ID: <145714.rc748881572@nixpkgs.nixlore.dev>
In-Reply-To: <145714.rc748873242@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev> <145714.rc748873242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#discussion_r748881572
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -120,12 +120,19 @@ let
> [...]
> +    in
>      ''
>        a) To temporarily allow ${remediation_phrase allow_attr}, you can use an environment variable
>           for a single invocation of the nix tools.
>  
>             $ export ${remediation_env_var allow_attr}=1
> -
> +           ${lib.optionalString (! builtins ? currentSystem) flakeNote}

How do you add a comment into a multiline string? I would be happy to do that if you could figure this out.
