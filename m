From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: harden systemd units
Date: Sun, 16 May 2021 19:39:32 +0000
Message-ID: <123258.c841866751@nixpkgs.nixlore.dev>
In-Reply-To: <123258@nixpkgs.nixlore.dev>
References: <123258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123258#issuecomment-841866751
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man I've updated the `SystemCallFilter` and added some comments.

I also added `ProtectSystem = "strict";`, so now paths you want to access need to be added to `ReadOnlyPaths` or `ReadWritePaths`. Does that sound reasonable to you? The tests are not failing, but we would also need to add `security.acme.certs.<name>.directory`, wherever that gets used.
```
✗ PrivateNetwork=                                             Service has access to the host's network                                                             0.5
✗ RestrictAddressFamilies=~AF_(INET|INET6)                    Service may allocate Internet sockets                                                                0.3
✗ DeviceAllow=                                                Service has a device ACL with some special devices                                                   0.1
✗ IPAddressDeny=                                              Service does not define an IP address allow list                                                     0.2
✗ PrivateUsers=                                               Service has access to other users                                                                    0.2
✗ SystemCallFilter=~@privileged                               System call allow list defined for service, and @privileged is included (e.g. chown is allowed)      0.2
✗ RootDirectory=/RootImage=                                   Service runs within the host's root directory                                                        0.1
✗ UMask=                                                      Files created by service are world-readable by default                                               0.1

→ Overall exposure level for acme-a.example.test.service: 1.4 OK :-)
```
