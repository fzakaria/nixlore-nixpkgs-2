From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maestral: enable darwin support
Date: Wed, 01 May 2024 15:13:19 +0000
Message-ID: <235871.rc1586409370@nixpkgs.nixlore.dev>
In-Reply-To: <235871.patch.83ecbc8fdc29@nixpkgs.nixlore.dev>
References: <235871@nixpkgs.nixlore.dev> <235871.patch.83ecbc8fdc29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235871#discussion_r1586409370
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
> @@ -90,6 +97,19 @@ buildPythonPackage rec {
>      "test_locking_multiprocess"
>      # OSError: [Errno 95] Operation not supported
>      "test_move_preserves_xattrs"
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # maetral daemon does not start but worked in real environment
> +    "test_catching_non_ignored_events"

Very tiniest of nits: `maetral` -> `maestral`
