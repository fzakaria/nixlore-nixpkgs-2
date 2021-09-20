From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: json.exception.parse_error.101: ill-formed UTF-8 byte
Date: Mon, 20 Sep 2021 12:01:30 +0000
Message-ID: <138636.c922863491@nixpkgs.nixlore.dev>
In-Reply-To: <138636@nixpkgs.nixlore.dev>
References: <138636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138636#issuecomment-922863491
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

execsnoop during execution:

```
PCOMM            PID    PPID   RET ARGS
nix              3381810 3381795   0 /run/current-system/sw/bin/nix develop
git              3381820 3381810   0 /etc/profiles/per-user/dbe/bin/git -C /home/dbe/empty rev-parse --git-common-dir
git              3381821 3381810   0 /etc/profiles/per-user/dbe/bin/git -C /home/dbe/empty ls-files -z
```

and outputs from the commands

```
dbe@pp-ws-dbe ~/empty> git -C /home/dbe/empty rev-parse --git-common-dir                                                              1
.git
dbe@pp-ws-dbe ~/empty> git -C /home/dbe/empty ls-files -z
flake.lockflake.nix%
```
