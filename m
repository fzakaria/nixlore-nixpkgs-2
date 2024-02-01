From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cro-mag-rally: init at 3.0.0
Date: Thu, 01 Feb 2024 23:03:24 +0000
Message-ID: <179978.rc1475281204@nixpkgs.nixlore.dev>
In-Reply-To: <179978.patch.a1fa666ff57e@nixpkgs.nixlore.dev>
References: <179978@nixpkgs.nixlore.dev> <179978.patch.a1fa666ff57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179978#discussion_r1475281204
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cro-mag-rally/package.nix b/pkgs/by-name/cr/cro-mag-rally/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "CroMagRally";
> +  version = "unstable-2023-05-21";
> +
> +  src = fetchFromGitHub {
> +    owner = "jorio";
> +    repo = pname;

I do not think the repository name that we happen to pull the source from should depend on the package name. Removing this removes the need for the `rec` statement as well. The unstable version should also include the last published version (remember to update the commit message): https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming

```suggestion
stdenv.mkDerivation {
  pname = "CroMagRally";
  version = "3.0.0-unstable-2023-05-21";

  src = fetchFromGitHub {
    owner = "jorio";
    repo = "CroMagRally";
```
