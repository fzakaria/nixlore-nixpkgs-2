From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratman: init at 0.3.1
Date: Wed, 19 Jan 2022 16:05:29 +0000
Message-ID: <155619.rc787904711@nixpkgs.nixlore.dev>
In-Reply-To: <155619.patch.f97806e5b7eb@nixpkgs.nixlore.dev>
References: <155619@nixpkgs.nixlore.dev> <155619.patch.f97806e5b7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155619#discussion_r787904711
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ratman/default.nix b/pkgs/tools/networking/ratman/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "ratman";
> +  version = "0.3.0";
> +
> +  src = fetchurl {

I think fetchFromGitLab would be more appropriate here:

```
  src = fetchFromGitLab {
    domain = "git.irde.st";
    owner = "we";
    repo = "irdest";
    rev = "${pname}-${version}";
    sha256 = "0h1gjsfizkvw79ck4adl79l5grbwmhdrbxd9sd3d75695737rhzk";
  };
