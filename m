From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MariaDB build broken on `master`
Date: Fri, 11 Feb 2022 11:41:22 +0000
Message-ID: <159214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159214
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

MariaDB 10.6.6 does not seem to exist at the given source.

> `# nixos-rebuild boot --flake . -L`
>
> ```
> mariadb> trying https://downloads.mariadb.com/MariaDB/mariadb-10.6.6/source/mariadb-10.6.6.tar.gz
> mariadb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> mariadb>                                  Dload  Upload   Total   Spent    Left  Speed
> mariadb>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> mariadb> curl: (22) The requested URL returned error: 404
> mariadb> error: cannot download mariadb-10.6.6.tar.gz from any mirror
> error: builder for '/nix/store/k792kjxjlaazwgb1vr75xblcdncganba-mariadb-10.6.6.tar.gz.drv' failed with exit code 1
> ```

### Workaround

After reverting the commit d70e970e48589c25ec473fe6ab71291d8150dfc2 I was able to complete the system build.

### Maintainers

@ajs124 @das_j @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159214
