From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfposter: move out of python-modules fix build pin pypdf2
Date: Fri, 30 Jun 2023 21:21:55 +0000
Message-ID: <240414.rc1248293534@nixpkgs.nixlore.dev>
In-Reply-To: <240414.rc1246174840@nixpkgs.nixlore.dev>
References: <240414@nixpkgs.nixlore.dev> <240414.rc1246174840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240414#discussion_r1248293534
X-GitHub-Login: kirillrdy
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

yep, makes sense, done
