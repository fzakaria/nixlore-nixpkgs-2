From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea: using remote postgres server does not work
Date: Tue, 08 Aug 2023 19:50:12 +0000
Message-ID: <248009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248009
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've installed a gitea server with the following settings among other things, which I expected would use my remotely configured postgresql server. However, the database.host setting seems to be ignored and has installed a local postgresql server instead, and gitea is using that instead of using the remote server.

Maybe there is something else that needs to be set before I can use the remote server, but it is unclear to me what that should be.

Settings:

```
services.gitea = {
  enable = true;
  appName = "Toot toot Gitea";
  database = {
    host = "postgresql.localdomain";
    type = "postgres";
    passwordFile = config.age.secrets.giteadbpw.path;
  };
  stateDir = "/keep/gitea";
  settings = {
    database = {
      LOG_SQL = false;
    };

```

### Notify maintainers

🍀 @srhb @Ma27 @theHedgehog0 🍀 

Much thanks,
-voidzero

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248009
