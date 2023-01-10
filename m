From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-tools: init at 0.12.1
Date: Tue, 10 Jan 2023 22:55:04 +0000
Message-ID: <208433.rc1066424136@nixpkgs.nixlore.dev>
In-Reply-To: <208433.rc1066365244@nixpkgs.nixlore.dev>
References: <208433@nixpkgs.nixlore.dev> <208433.rc1066365244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208433#discussion_r1066424136
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/alice-tools/default.nix b/pkgs/tools/games/alice-tools/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    rev = version;
> +    fetchSubmodules = true;
> +    hash = "sha256-uXiNNneAOTDupgc+ZvaeRNbEQFJBv4ppdEc3kZeUsg8=";
> +  };
> +
> +  patches = [
> +    # Improves DCF & PCF parsing
> +    # Remove when version > 0.12.1

One patch is for the `libsys4` submodule which handles the format parsing & converting, the other for `alice-tools` which provides the CLI/GUI and calls into the library. Both need a patch for it to work. Will clarify with a comment.
