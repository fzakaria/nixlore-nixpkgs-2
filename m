From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlas: init at 0.9.0
Date: Sun, 06 Aug 2023 11:56:16 +0000
Message-ID: <201531.rc1285207727@nixpkgs.nixlore.dev>
In-Reply-To: <201531.patch.0c1097044d53@nixpkgs.nixlore.dev>
References: <201531@nixpkgs.nixlore.dev> <201531.patch.0c1097044d53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201531#discussion_r1285207727
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/atlas/default.nix b/pkgs/development/tools/database/atlas/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "atlas";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ariga";
> +    repo = pname;

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
