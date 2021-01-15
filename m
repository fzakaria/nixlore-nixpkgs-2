From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Offer way to limit python modules exposed by a package
Date: Fri, 15 Jan 2021 15:55:15 +0000
Message-ID: <109460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109460
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/issues/81482 , we had two packages which incorrectly exported a `test` module, we solved this with a specific shell hook which removed just that directory, but it might be nice to make this generic as now there's another issue with two packages exporting an `examples` modules.

maybe something like:
```
  removePythonModules = [ "examples" ];
```
and the hook would be something like:
```
  for module in ${removePythonModules[@]}; do
    echo "Removing @sitePackages@/${module}"
    rm -r $out/@sitePackages@/${module}
  done
```

cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109460
