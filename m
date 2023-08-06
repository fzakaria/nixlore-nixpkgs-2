From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fm: init at unstable-2022-06-08
Date: Sun, 06 Aug 2023 11:53:24 +0000
Message-ID: <193730.rc1285207386@nixpkgs.nixlore.dev>
In-Reply-To: <193730.patch.768be32da303@nixpkgs.nixlore.dev>
References: <193730@nixpkgs.nixlore.dev> <193730.patch.768be32da303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193730#discussion_r1285207386
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/fm/default.nix b/pkgs/applications/file-managers/fm/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "fm";
> +  version = "unstable-2022-06-08";
> +
> +  src = fetchFromGitHub {
> +    owner = "euclio";
> +    repo = pname;

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
