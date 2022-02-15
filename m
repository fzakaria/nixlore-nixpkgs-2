From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Tue, 15 Feb 2022 16:30:25 +0000
Message-ID: <159973.c1040489552@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#issuecomment-1040489552
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this does not work.

I have in my configuration.nix the following:

```
    services.vaultwarden = {
        enable = true;
        dbBackend = "sqlite";
        config = {
            domain = "https://my.domain.tld:443";
            signupsAllowed = true;
            # The rocketPort option should match the value of the port in the reverse-proxy
            rocketPort = 8222;
            dataFolder = "/data/bitwarden/data";
#            databaseUrl = "/data/bitwarden/data/db.sqlite3";
        };
        # The environment file contiains secrets and is stored in pass
        environmentFile = "/data/bitwarden/envfile";
    };
```

When using this patch above, vaultwarden refuses to start

```
journalctl -u vaultwarden -b0
-- Journal begins at Tue 2022-02-15 16:03:22 CET, ends at Tue 2022-02-15 17:26:43 CET. --
Feb 15 17:26:23 freshNixos systemd[1]: Started vaultwarden.service.
Feb 15 17:26:23 freshNixos vaultwarden[979]: /--------------------------------------------------------------------\
Feb 15 17:26:23 freshNixos vaultwarden[979]: |                        Starting Vaultwarden                        |
Feb 15 17:26:23 freshNixos vaultwarden[979]: |--------------------------------------------------------------------|
Feb 15 17:26:23 freshNixos vaultwarden[979]: | This is an *unofficial* Bitwarden implementation, DO NOT use the   |
Feb 15 17:26:23 freshNixos vaultwarden[979]: | official channels to report bugs/features, regardless of client.   |
Feb 15 17:26:23 freshNixos vaultwarden[979]: | Send usage/configuration questions or feature requests to:         |
Feb 15 17:26:23 freshNixos vaultwarden[979]: |   https://vaultwarden.discourse.group/                             |
Feb 15 17:26:23 freshNixos vaultwarden[979]: | Report suspected bugs/issues in the software itself at:            |
Feb 15 17:26:23 freshNixos vaultwarden[979]: |   https://github.com/dani-garcia/vaultwarden/issues/new            |
Feb 15 17:26:23 freshNixos vaultwarden[979]: \--------------------------------------------------------------------/
Feb 15 17:26:23 freshNixos vaultwarden[979]: [INFO] No .env file found.
Feb 15 17:26:23 freshNixos vaultwarden[979]: [2022-02-15 17:26:23.861][vaultwarden][ERROR] Error creating keys, exiting...
Feb 15 17:26:23 freshNixos systemd[1]: vaultwarden.service: Main process exited, code=exited, status=1/FAILURE
Feb 15 17:26:23 freshNixos systemd[1]: vaultwarden.service: Failed with result 'exit-code'.
```

```
[root@freshNixos:/data/bitwarden]# ls -al
total 10
drwxr-xr-x 3 root        root            4 Feb 15 17:02 .
drwxr-xr-x 3 root        root            3 Feb 15 16:34 ..
drwxr-xr-x 2 vaultwarden vaultwarden     2 Feb 15 17:02 data
-rwxr-xr-x 1 root        root        18123 Feb 15 16:35 envfile

[root@freshNixos:/data/bitwarden/data]# ls -al
total 1
drwxr-xr-x 2 vaultwarden vaultwarden 2 Feb 15 17:02 .
drwxr-xr-x 3 root        root        4 Feb 15 17:02 ..
```
