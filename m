From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Fri, 19 Aug 2022 09:59:07 +0000
Message-ID: <179962.rc950025767@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc920015564@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc920015564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r950025767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.2.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.2.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchurl, unzip }:
> +
> +let
> +
> +  src = fetchurl {
> +    url = "http://www.oasis-open.org/docbook/sgml/4.2/docbook-4.2.zip";
> +    sha256 = "Z+vSyUs0JxjGhl0t5g9dT/Atd6fksNnnKkjEXysmNcM=";

We can only strip ``sha256:`` not ``sha256-`` because that is an important part for the base64 encoded hash and also makes the migration path to hash a lot easier when you can just change the variabel name.
