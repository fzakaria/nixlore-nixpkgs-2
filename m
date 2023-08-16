From: "alxsimon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwa-mem2: init at version 2.2.1
Date: Wed, 16 Aug 2023 18:45:03 +0000
Message-ID: <248172.rc1296300796@nixpkgs.nixlore.dev>
In-Reply-To: <248172.rc1295504858@nixpkgs.nixlore.dev>
References: <248172@nixpkgs.nixlore.dev> <248172.rc1295504858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248172#discussion_r1296300796
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bwa-mem2/default.nix b/pkgs/applications/science/biology/bwa-mem2/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "bwa-mem2";
> +  version = "v2.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "bwa-mem2";
> +    repo = "bwa-mem2";
> +    rev = "cf4306a47dac35e7e79a9e75398a35f33900cfd0";

ah yes, the issue here is that we need the latest commit as the version 2.2.1 was patched but no new version was made. I don't know how to best deal with that.

The tag 2.2.1 had compiling errors
see here https://github.com/bwa-mem2/bwa-mem2/pull/205
and commit https://github.com/bwa-mem2/bwa-mem2/commit/7cf8ee50f689d5528412b64dd8c87ac237823f1c
