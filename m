From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesomebump: 5.1 -> 5.1.1
Date: Mon, 21 Sep 2020 15:04:11 +0000
Message-ID: <91040.rc492124019@nixpkgs.nixlore.dev>
In-Reply-To: <91040.patch.816386eda576@nixpkgs.nixlore.dev>
References: <91040@nixpkgs.nixlore.dev> <91040.patch.816386eda576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91040#discussion_r492124019
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
> @@ -2,12 +2,12 @@
>  
>  
>  let
> -  version = "5.1";
> +  version = "5.1.1";
>  
>    src = fetchgit {
>      url = "https://github.com/kmkolasinski/AwesomeBump.git";

Prefer `fetchFromGitHub` to `fetchgit`:

```suggestion
  src = fetchFromGitHub {
    owner = "kmkolasinski";
    repo = "AwesomeBump";
```

(And don't forget to replace `fetchgit` with `fetchFromGitHub` on line 1, but GitHub won't let me suggest  a change on line 1 for some reason...)
