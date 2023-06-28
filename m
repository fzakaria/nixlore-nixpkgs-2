From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsbck: init at 0.3.2
Date: Wed, 28 Jun 2023 17:15:50 +0000
Message-ID: <240312.rc1245534715@nixpkgs.nixlore.dev>
In-Reply-To: <240312.patch.8d424b681ce2@nixpkgs.nixlore.dev>
References: <240312@nixpkgs.nixlore.dev> <240312.patch.8d424b681ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240312#discussion_r1245534715
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/awsbck/default.nix b/pkgs/tools/backup/awsbck/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "awsbck";
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "beeb";
> +    repo = pname;

Don't use `pname` inside `fetchFromGitHub`.

```suggestion
    repo = "awsbck";
```
