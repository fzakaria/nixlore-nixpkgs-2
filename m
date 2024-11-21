From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Thu, 21 Nov 2024 23:22:35 +0000
Message-ID: <237540.rc1853075305@nixpkgs.nixlore.dev>
In-Reply-To: <237540.patch.8bddbe02c523@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.patch.8bddbe02c523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1853075305
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker/package.nix b/pkgs/by-name/pr/prism-model-checker/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  stdenv,
> +  prism-model-checker-unwrapped,
> +  jre,
> +  symlinkJoin,
> +  makeWrapper,
> +  writeText,
> +}:
> +symlinkJoin {

I don't see that much point in having a symlinkJoin with only one link in there — just wrap the programs in the "unwrapped" package (which should just become the main package)
