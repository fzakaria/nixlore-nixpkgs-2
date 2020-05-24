From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages.swagger doesn't work
Date: Sun, 24 May 2020 03:09:49 +0000
Message-ID: <88741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88741
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nodePackages.swagger` doesn't create an application

**To Reproduce**
Steps to reproduce the behavior:

```
[brian@leungbk-nixos:~]$ nix-shell -p nodePackages.swagger nodejs

[nix-shell:~]$ swagger project create hello-world
? Framework? connect

/nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/node_modules/js-yaml/lib/js-yaml/dumper.js:756
      throw new YAMLException('unacceptable kind of an object to dump ' + type);
      ^
YAMLException: unacceptable kind of an object to dump [object Error]
    at writeNode (/nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/node_modules/js-yaml/lib/js-yaml/dumper.js:756:13)
    at writeBlockSequence (/nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/node_modules/js-yaml/lib/js-yaml/dumper.js:521:9)
    at writeNode (/nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/node_modules/js-yaml/lib/js-yaml/dumper.js:740:9)
    at dump (/nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/node_modules/js-yaml/lib/js-yaml/dumper.js:817:7)
    at Object.safeDump (/nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/node_modules/js-yaml/lib/js-yaml/dumper.js:823:10)
    at print (/nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/lib/util/cli.js:100:22)
    at printAndExit (/nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/lib/util/cli.js:85:5)
    at cb (/nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/lib/util/cli.js:155:5)
    at /nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/lib/commands/project/project.js:105:25
    at /nix/store/5r6ai2w3mjfz4a43yagh1vr2rzb4ayqw-node_swagger-0.7.5/lib/node_modules/swagger/lib/commands/project/project.js:330:23
```


**Expected behavior**
Generate an app

**Notify maintainers**
@adisbladis

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.13-gnu, NixOS, 20.09pre226148.0f5ce2fac0c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(brian): `"nixos-20.09pre225673.8ba41a1e149"`
 - channels(root): `"nixos-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88741
