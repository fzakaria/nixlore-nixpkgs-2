From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: init at 1.3.8.6
Date: Fri, 16 Jun 2023 01:27:36 +0000
Message-ID: <237197.rc1231680714@nixpkgs.nixlore.dev>
In-Reply-To: <237197.rc1225949985@nixpkgs.nixlore.dev>
References: <237197@nixpkgs.nixlore.dev> <237197.rc1225949985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237197#discussion_r1231680714
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +# requires python39 due to https://stackoverflow.com/a/71902541
> +python39.pkgs.buildPythonApplication rec {
> +  pname = "easyabc";
> +  version = "1.3.8.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "jwdj";
> +    repo = pname;

1. there is no real advantage on parameterization of a thing that will never change
2. being equal is not a good reason to parameterize something
3. sometimes `repo` is not perfectly equal to `pname`. 
     Examples: 
     1. it is insane to generate `openMSX` from `openmsx`.
     2. how precisely `pil` can generate `Imaging`?
4. it creates a useless dependency link between two otherwise unrelated statements, generating a more complicated data graph for no benefit.
