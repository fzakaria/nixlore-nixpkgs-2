From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Thu, 29 Dec 2022 16:40:19 +0000
Message-ID: <207605.rc1059051289@nixpkgs.nixlore.dev>
In-Reply-To: <207605.rc1058961575@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.rc1058961575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1059051289
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-pecl.nix b/pkgs/build-support/build-pecl.nix
> @@ -34,4 +34,11 @@ stdenv.mkDerivation (args // {
> [...]
>    checkPhase = "NO_INTERACTON=yes make test";
> +
> +  passthru = {
> +    // This flag has been introduced for `nix-update` so that tool is able to
> +    // work correctly with PHP extensions.
> +    // See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
> +    isPhpExtension = true;
> +  };

Fixed. Thanks!
