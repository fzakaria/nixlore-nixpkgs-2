From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: rework runCommand' into runCommandWith && expose
Date: Wed, 10 Mar 2021 18:39:17 +0000
Message-ID: <114694.rc591775237@nixpkgs.nixlore.dev>
In-Reply-To: <114694.rc591774923@nixpkgs.nixlore.dev>
References: <114694@nixpkgs.nixlore.dev> <114694.rc591774923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114694#discussion_r591775237
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -42,13 +27,56 @@ rec {
> [...]
> +    , derivationArgs ? {}
> +    , name
> +    }: buildCommand:
> +    stdenv.mkDerivation ({
> +      name = lib.strings.sanitizeDerivationName name;
> +      inherit buildCommand;
> +      passAsFile = [ "buildCommand" ]
> +        ++ (derivationArgs.passAsFile or []);

That way the first commit is a pure refactor for the existing commands, and the second changes behavior.
