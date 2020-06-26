From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcui: init at 0.1.1
Date: Fri, 26 Jun 2020 18:31:08 +0000
Message-ID: <91627.rc446345438@nixpkgs.nixlore.dev>
In-Reply-To: <91627.patch.3569a3863be7@nixpkgs.nixlore.dev>
References: <91627@nixpkgs.nixlore.dev> <91627.patch.3569a3863be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91627#discussion_r446345438
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ddcui/default.nix b/pkgs/applications/misc/ddcui/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    # Using cmake instead of the also-supported qmake because ddcui's qmake
> +    # file is not currently written to support PREFIX installations.
> +    cmake
> +    pkg-config
> +    wrapQtAppsHook

You can remove wrapQtAppsHook and qtbase from inputs using proper Qt wrapping, see https://github.com/NixOS/nixpkgs/issues/65399.
