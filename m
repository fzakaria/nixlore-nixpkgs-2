From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grab-site: 2.2.0 -> 2.2.2; pythonPackages.ludios_wpull: 3.0.7 -> 3.0.9
Date: Thu, 28 Oct 2021 16:27:54 +0000
Message-ID: <142826.rc738561350@nixpkgs.nixlore.dev>
In-Reply-To: <142826.rc738261617@nixpkgs.nixlore.dev>
References: <142826@nixpkgs.nixlore.dev> <142826.rc738261617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142826#discussion_r738561350
X-GitHub-Login: symphorien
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

No unfortunately ihatemoney is a python lib imported by uwsgi. Nothing will ever depend on it, which is the reason why overrides like that are safe, but it must still be inside python3Packages.
