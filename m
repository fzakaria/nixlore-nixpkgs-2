From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats: consistent comment support
Date: Thu, 06 Apr 2023 16:45:17 +0000
Message-ID: <224456.rc1160035644@nixpkgs.nixlore.dev>
In-Reply-To: <224456.rc1159875031@nixpkgs.nixlore.dev>
References: <224456@nixpkgs.nixlore.dev> <224456.rc1159875031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224456#discussion_r1160035644
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -34,7 +39,7 @@ rec {
>    inherit (import ./formats/java-properties/default.nix { inherit lib pkgs; })
>      javaProperties;
>  
> -  json = {}: {
> +  json = { ... }: {

Originally I added `...` only to the `ini` formatter because the `generators.toINI` supported extra arguments that I didn't want to all duplicate.


> so that you could treat the formatter as arbitrary. (Any arguments they don't use are just ignored, so you could swap out without issue.)

I think it's better to get an error in such a case, it protects against spelling mistakes, e.g. `yaml { coment = "nope"; }` should error, not just ignore the argument. And this makes it clear which arguments are supported by which functions. The formats are individual and have very individual arguments, they don't need to share the same ones.
