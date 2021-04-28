From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Wed, 28 Apr 2021 16:09:07 +0000
Message-ID: <120526.c828581330@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-828581330
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, here we are. I've allowed certain character devices, that are used for UART and other protocols. At the same time I've migrated the `dialout` group from the user into the service as `SupplementaryGroups=`.

@mvnetbiz That should allow `zha` to work without setting explicit `DeviceAllow=` per device. Please retest.

I have still no idea if this is sufficient for bluetooth.

```
✗ PrivateNetwork=                                             Service has access to the host's network                                                                 0.5
✗ RestrictAddressFamilies=~AF_(INET|INET6)                    Service may allocate Internet sockets                                                                    0.3
✗ DeviceAllow=                                                Service has a device ACL with some special devices                                                       0.1
✗ IPAddressDeny=                                              Service does not define an IP address allow list                                                         0.2
✗ PrivateDevices=                                             Service potentially has access to hardware devices                                                       0.2
✗ PrivateUsers=                                               Service has access to other users                                                                        0.2
✗ SystemCallFilter=~@resources                                System call allow list defined for service, and @resources is included (e.g. ioprio_set is allowed)      0.2
✗ RootDirectory=/RootImage=                                   Service runs within the host's root directory                                                            0.1
✗ SupplementaryGroups=                                        Service runs with supplementary groups                                                                   0.1
✗ RestrictAddressFamilies=~AF_UNIX                            Service may allocate local sockets                                                                       0.1

→ Overall exposure level for home-assistant.service: 1.6 OK 🙂
```
