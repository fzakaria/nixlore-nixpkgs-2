From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Thu, 20 May 2021 01:25:40 +0000
Message-ID: <121555.rc635684395@nixpkgs.nixlore.dev>
In-Reply-To: <121555.patch.9854504df891@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev> <121555.patch.9854504df891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#discussion_r635684395
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mix2nix/default.nix b/pkgs/development/tools/mix2nix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "mix2nix";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "ydlr";
> +    repo = "mix2nix";
> +    rev = "66c277bdffb93da9a63e3f1ea42432a73e572b51";

Should we do `let version = "0.1.3"; in ...` or `mkDerivation rec { ... }` and do `rev = version;` here?
