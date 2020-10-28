From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.21.2 -> 1.22.0
Date: Wed, 28 Oct 2020 15:47:15 +0000
Message-ID: <101853.rc513553799@nixpkgs.nixlore.dev>
In-Reply-To: <101853.rc512812468@nixpkgs.nixlore.dev>
References: <101853@nixpkgs.nixlore.dev> <101853.rc512812468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101853#discussion_r513553799
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -53,6 +53,7 @@ buildPythonApplication rec {
>      typing-extensions
>      authlib
>      pyjwt
> +    hiredis

The best would maybe be to add a `enableRedis ? false` flag to the derivation if it doesn't work with the nixos module, and to add this as `lib.optional`?
