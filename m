From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] paperless: move `PYTHONPATH` definition to module
Date: Mon, 05 Sep 2022 13:36:38 +0000
Message-ID: <189856.rc962916698@nixpkgs.nixlore.dev>
In-Reply-To: <189856.patch.25e107b4438f@nixpkgs.nixlore.dev>
References: <189856@nixpkgs.nixlore.dev> <189856.patch.25e107b4438f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189856#discussion_r962916698
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -179,11 +179,7 @@ python.pkgs.pythonPackages.buildPythonApplication rec {
>    '';
>  
>    passthru = {
> -    inherit python;

This thunk should not be part of the backport because it breaks backwards compat.
