From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfsd: run rpc-statd as a normal user
Date: Mon, 07 Sep 2020 12:24:45 +0000
Message-ID: <96844.c688291243@nixpkgs.nixlore.dev>
In-Reply-To: <96844@nixpkgs.nixlore.dev>
References: <96844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96844#issuecomment-688291243
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works here though. I just tried shutting down the nfs service, remove the directory and reboot the nas. This is what is created:

```sh
# ls -la nfs
total 8
drwx------  1 statd statd 132 Sep  7 20:22 .
drwxr-xr-x  1 root  root  256 Sep  7 20:22 ..
-rw-r--r--  1 root  root  207 Sep  7 20:22 etab
-rw-------  1 root  root    0 Sep  7 20:22 .etab.lock
-rw-r--r--  1 root  root    0 Sep  7 20:22 export-lock
drwxr-xr-x  1 root  root    0 Sep  7 20:22 recovery
dr-xr-xr-x 11 root  root    0 Sep  7 20:22 rpc_pipefs
drwxr-xr-x  1 root  root    0 Sep  7 20:22 sm
drwxr-xr-x  1 root  root    0 Sep  7 20:22 sm.bak
-rw-r--r--  1 root  root    4 Sep  7 20:22 state
drwxr-xr-x  1 root  root    0 Sep  7 20:22 v4recovery
```
