From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Thu, 21 Oct 2021 10:10:30 +0000
Message-ID: <120352.c948460131@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-948460131
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the OpenVPN related processes run as the `openvpn` user are essentially system processes.  They don't use '/home', as it does not have any user data and such.  It does however store persistent information in system directories (like `/etc/openvpn3` and `/var/lib/openvpn3`).

Depending on distro and security setup, system processes may be further limited to what they are allowed to do and which file area they can access.

OpenVPN 3 Linux is designed to run with as few privileges and capabilities as possible.  And so far only the `openvpn3-service-netcfg` process is the only one required to start as root - but as soon as it has been able to set capabilities right and initialize, it drops all unneeded capabilities and permissions.  All other processes run as the `openvpn` (system) user and can be started directly as this user.
