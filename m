From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb: pre-start fails if authentication enabled
Date: Tue, 01 Sep 2020 12:06:04 +0000
Message-ID: <96901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96901
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On unstable and 20.03 the mongodb service fails with the following trivial config:
```nix
{ ... }:
{
  services.mongodb.enable = true;
  services.mongodb.initialRootPassword = "root";
  services.mongodb.enableAuth = true;
}
```
Error:
Sep 01 11:58:03 mongo 1ylffxc0jlhy4r08jzb784y95j8p9y6w-unit-script-mongodb-pre-start[530]: DB.prototype.runCommand@src/mongo/shell/db.js:132:1
Sep 01 11:58:03 mongo 1ylffxc0jlhy4r08jzb784y95j8p9y6w-unit-script-mongodb-pre-start[530]: DB.prototype.createUser@src/mongo/shell/db.js:1275:19
Sep 01 11:58:03 mongo 1ylffxc0jlhy4r08jzb784y95j8p9y6w-unit-script-mongodb-pre-start[530]: @(shell):1:1
Sep 01 11:58:03 mongo 1ylffxc0jlhy4r08jzb784y95j8p9y6w-unit-script-mongodb-pre-start[530]: 2020-09-01T11:58:03.517+0000 I NETWORK  [thread1] trying reconnect to 127.0.0.1:27017 (127.0.0.1) failed
Sep 01 11:58:03 mongo 1ylffxc0jlhy4r08jzb784y95j8p9y6w-unit-script-mongodb-pre-start[530]: 2020-09-01T11:58:03.517+0000 W NETWORK  [thread1] Failed to connect to 127.0.0.1:27017, in(checking socket for error after poll), reason: Connection refused
Sep 01 11:58:03 mongo 1ylffxc0jlhy4r08jzb784y95j8p9y6w-unit-script-mongodb-pre-start[530]: 2020-09-01T11:58:03.517+0000 I NETWORK  [thread1] reconnect 127.0.0.1:27017 (127.0.0.1) failed failed

**Notify maintainers**

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - mongodb
module:
  - mongodb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96901
