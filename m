From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Tue, 11 Aug 2020 00:15:22 +0000
Message-ID: <94881.rc468254524@nixpkgs.nixlore.dev>
In-Reply-To: <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev> <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#discussion_r468254524
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
> @@ -1,11 +1,14 @@
> -{ stdenv, lib, fetchFromGitHub, fetchpatch, libiconv, ruby ? null }:
> +{ coreutils, fetchFromGitHub, fetchpatch, file, gawk, gnugrep, gnused, less,
> +  lib, libiconv, makeWrapper, nano, stdenv, ruby ? null}:

Conventionally, the comma goes at the start of the line, and then the `}` on a line on its own:

```nix
{ foo, bar
, baz
}:
