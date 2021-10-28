From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.piaf: init 0.1.0
Date: Thu, 28 Oct 2021 11:06:05 +0000
Message-ID: <143129.rc738281054@nixpkgs.nixlore.dev>
In-Reply-To: <143129.rc738051446@nixpkgs.nixlore.dev>
References: <143129@nixpkgs.nixlore.dev> <143129.rc738051446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143129#discussion_r738281054
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gluten/default.nix b/pkgs/development/ocaml-modules/gluten/default.nix
> @@ -0,0 +1,15 @@
> +{ callPackage
> +, bigstringaf
> +, faraday
> +}:
> +
> +(callPackage ./generic.nix { }) {

What did you expect to be used instead?

`import` would require to list `generic.nix` arguments (buildDunePackage, fetchurl, lib) twice (one for args, one for import) in `default.nix` + `lwt.nix` + `lwt-unix.nix` + newer packages. Any edit on `generic.nix` arguments would require editing in +3 files.

I need more context to understand why this is a problem or what is the ideal solution.
