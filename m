From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: rework runCommand' into runCommandWith && expose
Date: Thu, 11 Mar 2021 22:12:41 +0000
Message-ID: <114694.rc592759078@nixpkgs.nixlore.dev>
In-Reply-To: <114694.patch.5ff857c6ba65@nixpkgs.nixlore.dev>
References: <114694@nixpkgs.nixlore.dev> <114694.patch.5ff857c6ba65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114694#discussion_r592759078
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -43,13 +27,60 @@ rec {
> [...]
> +    let
> +      # prevent infinite recursion with default no stdenv given
> +      defaultStdenv = stdenv;
> +    in
> +    { stdenv ? defaultStdenv
> +    , runLocal ? false
> +    , derivationArgs ? {}
> +    , name

document these with comments I’d say
