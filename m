From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Build `pulumi` binary and packages from source
Date: Tue, 25 Oct 2022 16:20:16 +0000
Message-ID: <196945.rc1004698908@nixpkgs.nixlore.dev>
In-Reply-To: <196945.rc1001074387@nixpkgs.nixlore.dev>
References: <196945@nixpkgs.nixlore.dev> <196945.rc1001074387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196945#discussion_r1004698908
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
> @@ -1,75 +1,62 @@
> [...]
> -
> -, mypy
>  }:
>  let
> -  data = import ./data.nix {};
> +  # Pulumi uses a pinned version because tests didn't pass with later versions, see
> +  # https://github.com/pulumi/pulumi/issues/10301
> +  grpcio-1_47 = grpcio.overrideAttrs (finalAttrs: previousAttrs: rec {

Right - the reason was that upstream explicitly reported test failures with the version currently in nixpkgs. As the tests seem to pass, I removed the pin now.
