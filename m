From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.codimd: Error: Please install sqlite3 package manually
Date: Mon, 07 Sep 2020 17:25:48 +0000
Message-ID: <97377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97377
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using sqlite as backend yields the following error
```
Sep 07 19:05:22 fr-desktop codimd[6179]: Error: Please install sqlite3 package manually
Sep 07 19:05:22 fr-desktop codimd[6179]:     at ConnectionManager._loadDialectModule (/nix/store/vxidbmisivc15x6ac431sm6ch0cm626k-codimd/node_modules/sequelize/lib/dialects/abstract/connection-manager.js:81:15)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at new ConnectionManager (/nix/store/vxidbmisivc15x6ac431sm6ch0cm626k-codimd/node_modules/sequelize/lib/dialects/sqlite/connection-manager.js:22:21)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at new SqliteDialect (/nix/store/vxidbmisivc15x6ac431sm6ch0cm626k-codimd/node_modules/sequelize/lib/dialects/sqlite/index.js:14:30)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at new Sequelize (/nix/store/vxidbmisivc15x6ac431sm6ch0cm626k-codimd/node_modules/sequelize/lib/sequelize.js:324:20)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Object.<anonymous> (/nix/store/vxidbmisivc15x6ac431sm6ch0cm626k-codimd/lib/models/index.js:23:15)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Module._compile (internal/modules/cjs/loader.js:778:30)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Object.Module._extensions..js (internal/modules/cjs/loader.js:789:10)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Module.load (internal/modules/cjs/loader.js:653:32)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at tryModuleLoad (internal/modules/cjs/loader.js:593:12)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Function.Module._load (internal/modules/cjs/loader.js:585:3)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Module.require (internal/modules/cjs/loader.js:692:17)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at require (internal/modules/cjs/helpers.js:25:18)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Object.<anonymous> (/nix/store/vxidbmisivc15x6ac431sm6ch0cm626k-codimd/app.js:26:14)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Module._compile (internal/modules/cjs/loader.js:778:30)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Object.Module._extensions..js (internal/modules/cjs/loader.js:789:10)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Module.load (internal/modules/cjs/loader.js:653:32)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at tryModuleLoad (internal/modules/cjs/loader.js:593:12)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Function.Module._load (internal/modules/cjs/loader.js:585:3)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at Function.Module.runMain (internal/modules/cjs/loader.js:831:12)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at startup (internal/bootstrap/node.js:283:19)
Sep 07 19:05:22 fr-desktop codimd[6179]:     at bootstrapNodeJSCore (internal/bootstrap/node.js:623:3)

```
How should sqlite be added? Should yarn be ran again?

**To Reproduce**
```
  services.codimd = {
    enable = true;
    configuration.db = {
      dialect = "sqlite";
      storage = "/var/lib/codimd/db.codimd.sqlite";
    };
  };

```
**Notify maintainers**
@WilliButz

**Metadata**
```
# nixos-version
20.09.20200820.c59ea8b (Nightingale)
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: `services.codimd`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97377
