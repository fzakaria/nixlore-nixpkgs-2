From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notes: init at 2.2.0
Date: Wed, 29 Mar 2023 14:05:59 +0000
Message-ID: <223554.rc1152000874@nixpkgs.nixlore.dev>
In-Reply-To: <223554.rc1151971060@nixpkgs.nixlore.dev>
References: <223554@nixpkgs.nixlore.dev> <223554.rc1151971060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223554#discussion_r1152000874
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notes/default.nix b/pkgs/applications/office/notes/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "notes";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "nuttyartist";
> +    repo = "notes";
> +    fetchSubmodules = true;

disable `fetchSubmodules` and package those bundled ones.

`qmarkdowntextedit` has already been in nixpkgs.

Since auto-updating is disabled, which is good for nixpkgs, you do not need to package `QSimpleUpdater`.
