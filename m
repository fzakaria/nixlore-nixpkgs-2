From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grab-site: 2.2.0 -> 2.2.2; pythonPackages.ludios_wpull: 3.0.7 -> 3.0.9
Date: Thu, 28 Oct 2021 16:24:56 +0000
Message-ID: <142826.rc738558917@nixpkgs.nixlore.dev>
In-Reply-To: <142826.rc738261617@nixpkgs.nixlore.dev>
References: <142826@nixpkgs.nixlore.dev> <142826.rc738261617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142826#discussion_r738558917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/grab-site/default.nix b/pkgs/tools/backup/grab-site/default.nix
> @@ -4,24 +4,32 @@ let
>      self = python;
>      packageOverrides = self: super: {
>        tornado = super.tornado_4;
> +
> +      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {
> +        version = "1.3.24";

> but I can introduce a sqlalchemy_1_3.

This should only be done in exceptional cases because if a python environment is created with sqlalchemy_1_3 and sqlalchemy it does not get handled well by python and causes bugs. Also I am not sure if this override is fully what the docs suggest to use https://github.com/NixOS/nixpkgs/blob/c70224e6e870b99b143652ada9a61b5cae6ce291/doc/languages-frameworks/python.section.md?plain=1#L964-L978.


OT:

@symphorien can you move ihatemoney from pythonPackages under applications or similar? Such overrides are not allowed in pythonPackages because they case massive issues when a python environment contains different versions of the same package.
