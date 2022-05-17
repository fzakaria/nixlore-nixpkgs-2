From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uamqp: re-introduce darwin-fixing patch
Date: Tue, 17 May 2022 11:34:04 +0000
Message-ID: <173026.rc874702234@nixpkgs.nixlore.dev>
In-Reply-To: <173026.rc873157460@nixpkgs.nixlore.dev>
References: <173026@nixpkgs.nixlore.dev> <173026.rc873157460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173026#discussion_r874702234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uamqp/default.nix b/pkgs/development/python-modules/uamqp/default.nix
> @@ -23,6 +23,10 @@ buildPythonPackage rec {
>      sha256 = "sha256-guhfOMvddC4E+oOmvpeG8GsXEfqLcSHVdtj3w8fF2Vs=";
>    };
>  
> +  patches = lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [

```suggestion
  patches = lib.optionals stdenv.isx86_64 [
```

how about? Maybe we can update the patch like this the next time instead of removing it.
