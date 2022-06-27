From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: make systemd optional
Date: Mon, 27 Jun 2022 21:52:06 +0000
Message-ID: <168453.rc907828534@nixpkgs.nixlore.dev>
In-Reply-To: <168453.patch.95a7f0244aa8@nixpkgs.nixlore.dev>
References: <168453@nixpkgs.nixlore.dev> <168453.patch.95a7f0244aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168453#discussion_r907828534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildGoModule, makeWrapper, fetchFromGitHub, pythonPackages, pkg-config, systemd, hostname, extraTags ? [] }:
> +{ lib, stdenv, buildGoModule, makeWrapper, fetchFromGitHub, pythonPackages, pkg-config, systemd, hostname, withSystemd ? stdenv.isLinux, extraTags ? [] }:

The line is getting pretty lone. We should switch to one input per line format.
