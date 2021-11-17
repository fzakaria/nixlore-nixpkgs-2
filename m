From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Software making use of mariadb-connector can't find my_config.h
Date: Wed, 17 Nov 2021 02:35:37 +0000
Message-ID: <146340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146340
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Software making use of mariadb-connector can't find my_config.h

### Steps To Reproduce
Something like this:
```
      mach-nix.buildPythonPackage {
        pname = "mysql-python";
        version = "1.2.5";
        requirements = "";
        src = "https://github.com/farcepest/MySQLdb1/archive/refs/tags/MySQLdb-1.2.5.tar.gz";
        propagatedBuildInputs = [ pkgs.mariadb.client pkgs.mariadb-connector-c ];
        configurePhase = ''
          export PATH="${pkgs.mariadb-connector-c.dev}/bin:$PATH"
          mysql_config --help
          bash
        '';
      }
```
### Expected behavior
Builds successfully

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I tried building mariadb on my own, and this file seems to exist in mariadb/include/my_config.h . My attempts to patch mariadb with an overlay to not delete include files to get it to be found has failed.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
@thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146340
