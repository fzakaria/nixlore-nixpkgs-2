From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.11 -> 6.12
Date: Sat, 06 Aug 2022 17:45:11 +0000
Message-ID: <185412.rc939555408@nixpkgs.nixlore.dev>
In-Reply-To: <185412.patch.629b18292cfb@nixpkgs.nixlore.dev>
References: <185412@nixpkgs.nixlore.dev> <185412.patch.629b18292cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185412#discussion_r939555408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/expose-setup.py.patch b/pkgs/tools/admin/pgadmin/expose-setup.py.patch
> @@ -25,41 +19,42 @@ index 5592d1b04..131eaa1ed 100644
> [...]
> + if 'SERVER_MODE' in globals():
> +@@ -91,6 +90,9 @@ def load_servers(args):
> + def setup_db(app):
> +     """Setup the configuration database."""
> +
> ++    # here we need an additional import, since the call to setup_db changed
> ++    # https://redmine.postgresql.org/projects/pgadmin4/repository/2/revisions/3a69d50458f57d19948b867aec55c55d635a36e5/diff/web/setup.py
> ++    import config

It is not enough to import it in line 29 instead?
