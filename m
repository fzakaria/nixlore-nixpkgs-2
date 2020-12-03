From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Thu, 03 Dec 2020 13:51:05 +0000
Message-ID: <91724.rc535242723@nixpkgs.nixlore.dev>
In-Reply-To: <91724.rc535240492@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev> <91724.rc535240492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#discussion_r535242723
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -81,6 +92,61 @@ let
> [...]
> +              }
> +            ) {} extensions;
> +        }
> +        // extraPolicies;
> +      };
> +
> +      mozillaCfg = builtins.toFile "mozilla.cfg" ''
> +// First line must be a comment

Its not because toFile does not strip tabs away and this file format needs a comment without spaces at the beginning
