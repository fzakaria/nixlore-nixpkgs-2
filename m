From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskserver: Enable cfg.group to read clients' certificates
Date: Tue, 16 Jan 2024 11:20:33 +0000
Message-ID: <235847.c1893546229@nixpkgs.nixlore.dev>
In-Reply-To: <235847@nixpkgs.nixlore.dev>
References: <235847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235847#issuecomment-1893546229
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to [inthe.am shutting down](https://github.com/coddingtonbear/inthe.am/discussions/427), I started setting up a taskserver on my day-to-day laptop, and I had to make a few more modifications to the `helper-tool.py` script to make all directories leading the keys' files executable, and readable by the group as well. Here's the result I reached which I'm satisfied with:

```
[drwxrwx--- taskd    taskd-group]  /var/lib/taskserver
├── [-rw------- taskd    taskd-group]  config
├── [-rw-r--r-- taskd    taskd-group]  .is_initialized
├── [drwxr-x--- taskd    taskd-group]  keys
│   ├── [-rw-r----- root     taskd-group]  ca.cert
│   ├── [-rw------- root     root    ]  ca.key
│   ├── [drwxr-x--- taskd    taskd-group]  doronbehar
│   │   └── [drwxr-x--- taskd    taskd-group]  doron
│   │       ├── [-rw-r----- root     taskd-group]  private.key
│   │       └── [-rw-r--r-- root     taskd-group]  public.cert
│   ├── [-rw-r----- root     taskd-group]  server.cert
│   ├── [-rw-r----- root     taskd-group]  server.crl
│   └── [-rw-r----- root     taskd-group]  server.key
├── [drwx------ taskd    taskd-group]  orgs
│   └── [drwx------ taskd    taskd-group]  doronbehar
│       ├── [drwx------ taskd    taskd-group]  groups
│       └── [drwx------ taskd    taskd-group]  users
│           └── [drwx------ taskd    taskd-group]  c3daa87a-fcad-446c-a437-f94d806e35df
│               └── [-rw------- taskd    taskd-group]  config
└── [drwxr-xr-x taskd-group taskd-group]  .stfolder
```

I feel confident to merge this and become responsible to any consequences. I also verified that the `nixosTests.taskserver` didn't break.
