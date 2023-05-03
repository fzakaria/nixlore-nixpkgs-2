From: "mpashton" <mpashton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wiki-js fails to start with Postgresql
Date: Wed, 03 May 2023 18:39:46 +0000
Message-ID: <229722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229722
X-GitHub-Login: mpashton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The wiki-js service fails to start when configured to use Postgresql.

### Steps To Reproduce
Set up wiki-js and postgresql with the following configuration:
```
  services.postgresql = {
    enable = true;
    ensureUsers = [
      {
        name = "wikijs";
        ensurePermissions = {
          "DATABASE wiki" = "ALL PRIVILEGES";
        };
      }
    ];
    ensureDatabases = [
      "wiki"
    ];
  };
  
  services.wiki-js = {
    enable = true;
    settings.db.host = "/run/postgresql";
  };
```

With this configuration, wiki-js fails to start (output from journalctl):

```console
May 03 10:38:16 precision node[143033]: 2023-05-03T17:38:16.608Z [MASTER] info: =======================================
May 03 10:38:16 precision node[143033]: 2023-05-03T17:38:16.612Z [MASTER] info: = Wiki.js 2.5.298 =====================
May 03 10:38:16 precision node[143033]: 2023-05-03T17:38:16.612Z [MASTER] info: =======================================
May 03 10:38:16 precision node[143033]: 2023-05-03T17:38:16.612Z [MASTER] info: Initializing...
May 03 10:38:17 precision node[143033]: 2023-05-03T17:38:17.445Z [MASTER] info: Using database driver pg for postgres [ OK ]
May 03 10:38:17 precision node[143033]: 2023-05-03T17:38:17.451Z [MASTER] info: Connecting to database...
May 03 10:38:17 precision postgres[143063]: [143063] LOG:  provided user name (wikijs) and authenticated user name (wiki-js) do not match
May 03 10:38:17 precision postgres[143063]: [143063] FATAL:  Peer authentication failed for user "wikijs"
May 03 10:38:17 precision postgres[143063]: [143063] DETAIL:  Connection matched pg_hba.conf line 3: "local all all              peer"
May 03 10:38:17 precision node[143033]: 2023-05-03T17:38:17.467Z [MASTER] error: Database Connection Error: 28000 undefined:undefined
May 03 10:38:17 precision node[143033]: 2023-05-03T17:38:17.467Z [MASTER] warn: Will retry in 3 seconds... [Attempt 1 of 10]
```

### Expected behavior
wiki-js starts successfully.

### Workaround

Users can work around this problem by adding the following lines to the Postgres configuration:

```
authentication = "local wiki all peer map=wikijs";
identMap = "wikijs wiki-js wikijs";
```    

This defines an identMap named `wikijs`, which permits the Unix user `wiki-js` to connect to the database as database user `wikijs`. It then tells Postgres to use this identMap for local peer connections to the database (called `wiki`).

### Additional context

This service is run as a Unix user called `wiki-js`, which is derived from the name of the service. It is that Unix user which tries to connect to Postgres.

The authentication method used with Postgres here is *peer*. With this method, Postgres normally expects that the Unix username will match the database username.

However, the wiki-js service is configured to connect to the database as database user `wikijs`, not `wiki-js`. Postgres sees that the Unix user is `wiki-js`, which does not match the database username, and rejects the connection. The workaround given above tells Postgres to make an exception for this.

There is currently no easy way to change the username which wiki-js uses to connect to the database.

### Notify maintainers

@Ma27 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 23.05 (Stoat), 23.05pre480050.1a411f23ba2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229722
