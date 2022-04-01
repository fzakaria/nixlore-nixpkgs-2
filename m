From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `formats.javaProperties`
Date: Fri, 01 Apr 2022 11:34:47 +0000
Message-ID: <166044.rc840496943@nixpkgs.nixlore.dev>
In-Reply-To: <166044.patch.9a0739cbe2b3@nixpkgs.nixlore.dev>
References: <166044@nixpkgs.nixlore.dev> <166044.patch.9a0739cbe2b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166044#discussion_r840496943
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/java-properties/default.nix b/pkgs/pkgs-lib/formats/java-properties/default.nix
> @@ -0,0 +1,89 @@
> +{ lib, pkgs }:
> +{
> +  javaProperties = { comment ? "Generated with Nix" }: {
> +    type = lib.types.attrsOf lib.types.str;
> +
> +    generate = name: value:
> +      pkgs.runCommand name

`runCommandLocal`, I don’t think substitution makes this faster.
