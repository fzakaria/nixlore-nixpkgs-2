From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taskserver not available after reboot
Date: Fri, 03 Sep 2021 10:10:04 +0000
Message-ID: <108662.c912423872@nixpkgs.nixlore.dev>
In-Reply-To: <108662@nixpkgs.nixlore.dev>
References: <108662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108662#issuecomment-912423872
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have re-enabled server reboots after a long time. I am now on NixOS 21.05, taskserver still does not start properly after a reboot:

journalctl -u taskserver.service

```-- Boot 28d3d1190312405ea9b1cc74d69f1fdb --
Sep 03 04:49:07 univac systemd[1]: Starting Taskwarrior Server...
Sep 03 04:49:16 univac systemd[1]: Started Taskwarrior Server.
Sep 03 04:49:19 univac taskd[1767]: 2021-09-03 02:49:19 ==== taskd 1.1.0  ====
Sep 03 04:49:19 univac taskd[1767]: 2021-09-03 02:49:19 Serving from /var/lib/taskserver
Sep 03 04:49:19 univac taskd[1767]: 2021-09-03 02:49:19 Using address task.pdp8.info
Sep 03 04:49:19 univac taskd[1767]: 2021-09-03 02:49:19 Using port 53589
Sep 03 04:49:19 univac taskd[1767]: 2021-09-03 02:49:19 Using family
Sep 03 04:49:19 univac taskd[1767]: 2021-09-03 02:49:19 Queue size 10 requests
Sep 03 04:49:19 univac taskd[1767]: 2021-09-03 02:49:19 Request size limit 10485760 bytes
Sep 03 04:49:19 univac taskd[1767]: 2021-09-03 02:49:19 IP logging off
Sep 03 04:49:19 univac taskd[1767]: 2021-09-03 02:49:19 CA          /var/lib/taskserver/keys/ca.cert
Sep 03 04:49:19 univac taskd[1767]: 2021-09-03 02:49:19 Certificate /var/lib/taskserver/keys/server.cert
Sep 03 04:49:19 univac systemd[1]: taskserver.service: Succeeded.
Sep 03 04:49:22 univac taskd[1767]: 2021-09-03 02:49:19 Private Key /var/lib/taskserver/keys/server.key
Sep 03 04:49:22 univac taskd[1767]: 2021-09-03 02:49:19 CRL         /var/lib/taskserver/keys/server.crl
Sep 03 04:49:22 univac taskd[1767]: 2021-09-03 02:49:19 Server starting
Sep 03 04:49:22 univac taskd[1767]: 2021-09-03 02:49:19 Name or service not known
```

I am not sure if the last line (`Name or service not known`) is related to my problem.  The dependencies taskserver-ca.service and taskserver-init.service seem to start without problems:

journalctl -u taskserver-init.service

```
-- Boot 28d3d1190312405ea9b1cc74d69f1fdb --
Sep 03 04:49:06 univac systemd[1]: Condition check resulted in Initialize Taskserver Data Directory being skipped.
```

journalctl -u taskserver-ca.service

```
-- Boot 28d3d1190312405ea9b1cc74d69f1fdb --
Sep 03 04:49:06 univac systemd[1]: Starting Initialize CA for TaskServer...
Sep 03 04:49:06 univac systemd[1]: taskserver-ca.service: Succeeded.
Sep 03 04:49:06 univac systemd[1]: Finished Initialize CA for TaskServer.
```

nix show-derivation /nix/store/hjgw3swhvy16x05fayqpnd9fjf45xagv-unit-taskserver.service/taskserver.service

```{
  "/nix/store/dx6zf3xl1bp59w4m84d5304mhyfylwqk-unit-taskserver.service.drv": {
    "outputs": {
      "out": {
        "path": "/nix/store/hjgw3swhvy16x05fayqpnd9fjf45xagv-unit-taskserver.service"
      }
    },
    "inputSrcs": [
      "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"
    ],
    "inputDrvs": {
      "/nix/store/575jkhddmqza28s4kkcnx1ldld33k6q4-findutils-4.7.0.drv": [
        "out"
      ],
      "/nix/store/9jcc8s8b65dgmlmg5aamanfdldpqq4vz-systemd-247.6.drv": [
        "out"
      ],
      "/nix/store/9lxqgzrl2iyysw156bkhj680kqff5yb6-gnused-4.8.drv": [
        "out"
      ],
      "/nix/store/d4xmbhifd1rqfgj829gcj59k1wgjr2v3-gnugrep-3.6.drv": [
        "out"
      ],
      "/nix/store/dlgzg64pahx1fb6j41ncmb934639al4c-unit-script-taskserver-pre-start.drv": [
        "out"
      ],
      "/nix/store/pz4p1dfv4xb14zp29901pqbnb41nxhjp-taskserver-1.1.0.drv": [
        "out"
      ],
      "/nix/store/qhfr31s7q44hjrr9lq85ygb0q3l1rgwg-bash-4.4-p23.drv": [
        "out"
      ],
      "/nix/store/r97477j5dq9ii21qnj2gfpj837f2w74p-glibc-locales-2.32-54.drv": [
        "out"
      ],
      "/nix/store/s4753m2grvl14g0rqh1m0l73khkvcfkv-stdenv-linux.drv": [
        "out"
      ],
      "/nix/store/sf2qvgdhkvhnldd9sdx2wd9w4w3m4151-coreutils-8.32.drv": [
        "out"
      ],
      "/nix/store/v4bpvl15gvyidy8ijc946y3hdsf6spmc-tzdata-2020f.drv": [
        "out"
      ]
    },
    "platform": "x86_64-linux",
    "builder": "/nix/store/wv35g5lff84rray15zlzarcqi9fxzz84-bash-4.4-p23/bin/bash",
    "args": [
      "-e",
      "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"
    ],
    "env": {
      "allowSubstitutes": "",
      "buildCommand": "mkdir -p $out\necho -n \"$text\" > $out/taskserver.service\n",
      "buildInputs": "",
      "builder": "/nix/store/wv35g5lff84rray15zlzarcqi9fxzz84-bash-4.4-p23/bin/bash",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "name": "unit-taskserver.service",
      "nativeBuildInputs": "",
      "out": "/nix/store/hjgw3swhvy16x05fayqpnd9fjf45xagv-unit-taskserver.service",
      "outputs": "out",
      "passAsFile": "buildCommand",
      "patches": "",
      "preferLocalBuild": "1",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "stdenv": "/nix/store/1fdyxjsh9fsyiyv77giq21b9h5232hph-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux",
      "text": "[Unit]\nAfter=network.target\nDescription=Taskwarrior Server\n\n[Service]\nEnvironment=\"LOCALE_ARCHIVE=/nix/store/9ksblw1v19rvyq6km2dcrkkawr9z320n-glibc-locales-2.32-54/lib/locale/locale-archive\"\nEnvironment=\"PATH=/nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/bin:/nix/store/li07j4a263fbfp3rg96hlnb06dspvqk4-findutils-4.7.0/bin:/nix/store/gpjwx73lj7bynf2z0gamlwy47dzxdbml-gnugrep-3.6/bin:/nix/store/z3pg7gk6bxlgr5kjxfkac7y61ywqc026-gnused-4.8/bin:/nix/store/3jm3hhqf6kavkqvyy7kmcd5hxqvgdq3i-systemd-247.6/bin:/nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/sbin:/nix/store/li07j4a263fbfp3rg96hlnb06dspvqk4-findutils-4.7.0/sbin:/nix/store/gpjwx73lj7bynf2z0gamlwy47dzxdbml-gnugrep-3.6/sbin:/nix/store/z3pg7gk6bxlgr5kjxfkac7y61ywqc026-gnused-4.8/sbin:/nix/store/3jm3hhqf6kavkqvyy7kmcd5hxqvgdq3i-systemd-247.6/sbin\"\nEnvironment=\"TASKDDATA=/var/lib/taskserver\"\nEnvironment=\"TZDIR=/nix/store/ivqhm3wp18bq6462bfc0hqs5jyvh0j7v-tzdata-2020f/share/zoneinfo\"\n\n\n\nExecReload=/nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/bin/kill -USR1 $MAINPID\nExecStart=@/nix/store/simcpvzwgkdq29d052f1nn1v8r6xrwkd-taskserver-1.1.0/bin/taskd taskd server '--ca.cert=/var/lib/taskserver/keys/ca.cert' '--ciphers=' '--client.allow=' '--client.deny=' '--confirmation=true' '--daemon=false' '--debug=false' '--extensions=' '--ip.log=false' '--log=-' '--queue.size=10' '--request.limit=10485760' '--server.cert=/var/lib/taskserver/keys/server.cert' '--server.crl=/var/lib/taskserver/keys/server.crl' '--server.key=/var/lib/taskserver/keys/server.key' '--server=task.pdp8.info:53589' '--trust=strict'\nExecStartPre=/nix/store/dm7i1i145f8av7656lma231l3fbm8i5h-unit-script-taskserver-pre-start/bin/taskserver-pre-start\nGroup=taskd\nPermissionsStartOnly=true\nPrivateDevices=true\nPrivateTmp=true\nRestart=on-failure\nUser=taskd\n\n"
    }
  }
}
```

cat /etc/systemd/system/taskserver.service

```
[Unit]
After=network.target
Description=Taskwarrior Server

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/9ksblw1v19rvyq6km2dcrkkawr9z320n-glibc-locales-2.32-54/lib/locale/locale-archive"
Environment="PATH=/nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/bin:/nix/store/li07j4a263fbfp3rg96hlnb06dspvqk4-findutils-4.7.0/bin:/nix/store/gpjwx73lj7bynf2z0gamlwy47dzxdbml-gnugrep-3.6/bin:/nix/store/z3pg7gk6bxlgr5kjxfkac7y61ywqc026-gnused-4.8/bin:/nix/store/3jm3hhqf6kavkqvyy7kmcd5hxqvgdq3i-systemd-247.6/bin:/nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/sbin:/nix/store/li07j4a263fbfp3rg96hlnb06dspvqk4-findutils-4.7.0/sbin:/nix/store/gpjwx73lj7bynf2z0gamlwy47dzxdbml-gnugrep-3.6/sbin:/nix/store/z3pg7gk6bxlgr5kjxfkac7y61ywqc026-gnused-4.8/sbin:/nix/store/3jm3hhqf6kavkqvyy7kmcd5hxqvgdq3i-systemd-247.6/sbin"
Environment="TASKDDATA=/var/lib/taskserver"
Environment="TZDIR=/nix/store/ivqhm3wp18bq6462bfc0hqs5jyvh0j7v-tzdata-2020f/share/zoneinfo"



ExecReload=/nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/bin/kill -USR1 $MAINPID
ExecStart=@/nix/store/simcpvzwgkdq29d052f1nn1v8r6xrwkd-taskserver-1.1.0/bin/taskd taskd server '--ca.cert=/var/lib/taskserver/keys/ca.cert' '--ciphers=' '--client.allow=' '--client.deny=' '--confirmation=true' '--daemon=false' '--debug=false' '--extensions=' '--ip.log=false' '--log=-' '--queue.size=10' '--request.limit=10485760' '--server.cert=/var/lib/taskserver/keys/server.cert' '--server.crl=/var/lib/taskserver/keys/server.crl' '--server.key=/var/lib/taskserver/keys/server.key' '--server=task.pdp8.info:53589' '--trust=strict'
ExecStartPre=/nix/store/dm7i1i145f8av7656lma231l3fbm8i5h-unit-script-taskserver-pre-start/bin/taskserver-pre-start
Group=taskd
PermissionsStartOnly=true
PrivateDevices=true
PrivateTmp=true
Restart=on-failure
User=taskd
```
