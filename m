From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyctl_read_alloc: permission denied
Date: Sun, 16 Apr 2023 16:21:59 +0000
Message-ID: <95928.c1510424886@nixpkgs.nixlore.dev>
In-Reply-To: <95928@nixpkgs.nixlore.dev>
References: <95928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95928#issuecomment-1510424886
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding, the problem resides in `user@.service` which we probably use for NixOS (upstream systemd unit):

```
#  SPDX-License-Identifier: LGPL-2.1-or-later
#
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

[Unit]
Description=User Manager for UID %i
Documentation=man:user@.service(5)
After=user-runtime-dir@%i.service dbus.service systemd-oomd.service
Requires=user-runtime-dir@%i.service
IgnoreOnIsolate=yes

[Service]
User=%i
PAMName=systemd-user
Type=notify-reload
ExecStart=/nix/store/28njqxn2gywvz45pfgwim5b2g1dqdymv-systemd-253.2/lib/systemd/systemd --user
Slice=user-%i.slice
KillMode=mixed
Delegate=pids memory cpu
TasksMax=infinity
TimeoutStopSec=120s
KeyringMode=inherit
OOMScoreAdjust=100
```

The `KeyringMode=inherit` induces:

> KeyringMode=
           Controls how the kernel session keyring is set up for the service (see session-keyring(7) for details on the session keyring). Takes one of inherit, private, shared. If set to inherit no special
           keyring setup is done, and the kernel's default behaviour is applied. If private is used a new session keyring is allocated when a service process is invoked, and it is not linked up with any
           user keyring. This is the recommended setting for system services, as this ensures that multiple services running under the same system user ID (in particular the root user) do not share their
           key material among each other. If shared is used a new session keyring is allocated as for private, but the user keyring of the user configured with User= is linked into it, so that keys assigned
           to the user may be requested by the unit's processes. In this modes multiple units running processes under the same user ID may share key material. Unless inherit is selected the unique
           invocation ID for the unit (see below) is added as a protected key by the name "invocation_id" to the newly created session keyring. Defaults to private for services of the system service manager
           and to inherit for non-service units and for services of the user service manager.

I am unable to understand what is the default kernel's behavior, probably, we should have `shared` for `user@.service` which would enable user services to share keyring material if needed.
But that would be done over all user systemd services. I'm not sure this is something we want.

Though, if we want this to work in our "graphical session", we probably need to put it at the session scope level.

If we want this to work in our "user session" (i.e. (P|T)TY - including ssh -, graphical session), we need to put it at the slice level but `user@$uid.service` is included there too, so we share the secrets to the user systemd services.

Probably the smart thing to do to exploit the features completely is to determine the usecases.

(1) "unsecure" config: `KeyringMode=shared` on `user-$uid.slice`
(2) "secure" usecases:
   - define a set of services to share their keyring, put them under a slice/scope, add `KeyringMode=shared` on the slice/scope

In all the cases, I feel like this is suboptimal, what I want is probably process-level keyring but handled by systemd that survives across restarts which is `KeyringMode=private` on the keys I am interested in.

(An alternative is to use `LoadCredentials` and a UNIX socket server to fetch the data from the keyring.)
