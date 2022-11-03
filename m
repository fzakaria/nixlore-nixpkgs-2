From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barman: fix build on darwin
Date: Thu, 03 Nov 2022 11:50:09 +0000
Message-ID: <199276.rc1012800427@nixpkgs.nixlore.dev>
In-Reply-To: <199276.patch.72d82c24d29d@nixpkgs.nixlore.dev>
References: <199276@nixpkgs.nixlore.dev> <199276.patch.72d82c24d29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199276#discussion_r1012800427
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
> @@ -36,6 +37,9 @@ python3Packages.buildPythonApplication rec {
>    disabledTests = [
>      # Assertion error
>      "test_help_output"
> +  ] ++ lib.optionals stdenv.isDarwin [

```suggestion
  ] ++ lib.optionals python3Packages.stdenv.isDarwin [
```
