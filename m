From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfposter: move out of python-modules fix build pin pypdf2
Date: Thu, 29 Jun 2023 06:36:11 +0000
Message-ID: <240414.rc1246174840@nixpkgs.nixlore.dev>
In-Reply-To: <240414.patch.39e70ab2a60a@nixpkgs.nixlore.dev>
References: <240414@nixpkgs.nixlore.dev> <240414.patch.39e70ab2a60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240414#discussion_r1246174840
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfposter/default.nix b/pkgs/applications/misc/pdfposter/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, python3, fetchPypi }:
> +let
> +  localPython = python3.override {
> +    self = localPython;
> +    packageOverrides = self: super: {
> +      pypdf2 = super.pypdf2.overridePythonAttrs (oldAttrs: rec {

please put a link to the upstream merge request in a comment here
