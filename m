From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.11 -> 6.12
Date: Sat, 06 Aug 2022 19:24:43 +0000
Message-ID: <185412.rc939567202@nixpkgs.nixlore.dev>
In-Reply-To: <185412.rc939555408@nixpkgs.nixlore.dev>
References: <185412@nixpkgs.nixlore.dev> <185412.rc939555408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185412#discussion_r939567202
X-GitHub-Login: gador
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

The import in line 29 was moved in pgadmin4 6.12 from the main routine to the global space. Unfortunately, the nixos module pf pgadmin fails with an importError, since it cannot find `config`. I suspect, its because `config` is local to the `setup.py` file and when imported globally, it fails to find it. 
It works when not imported at the top of the file, since the normal call to the script doesn't import any local source files. They changed the call from `pgadmin4.py` to the `setup_db.py`. For reference, this was the call to the script before:
```
# Check if the database exists. If it does not, create it.
if not os.path.isfile(config.SQLITE_PATH):
setup_py = os.path.join(
os.path.dirname(os.path.realpath(u_encode(__file__, fs_encoding))),
'setup.py'
)
exec(open(file_quote(setup_py), 'r').read())
```

Now, it is just called with:
```
# Check if the database exists. If it does not, create it.
--
if not os.path.isfile(config.SQLITE_PATH):
setup.setup_db(app)
```

This is why `import config` needs to be in the `setup_db` routine and needs to be removed from the global import for nixpkgs.
