From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry2nix: cross fixes
Date: Tue, 24 Nov 2020 16:28:39 +0000
Message-ID: <104707.rc529710769@nixpkgs.nixlore.dev>
In-Reply-To: <104707.patch.2240f37a107f@nixpkgs.nixlore.dev>
References: <104707@nixpkgs.nixlore.dev> <104707.patch.2240f37a107f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104707#discussion_r529710769
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix
> @@ -120,6 +120,8 @@ self: super:
>  
>    cryptography = super.cryptography.overridePythonAttrs (
>      old: {
> +      nativeBuildInputs = old.nativeBuildInputs or []
> +        ++ stdenv.lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) self.python.pythonForBuild.pkgs.cffi;

this is fixed on staging-next, ~the whole `nativeBuildInputs` override can be removed~
Wait, I need to check...
