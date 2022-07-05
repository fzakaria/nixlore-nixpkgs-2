From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNDC does not work for bind+dhcpd setups on NixOS 22.05
Date: Tue, 05 Jul 2022 03:13:45 +0000
Message-ID: <175624.c1174556934@nixpkgs.nixlore.dev>
In-Reply-To: <175624@nixpkgs.nixlore.dev>
References: <175624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175624#issuecomment-1174556934
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as I'm switching to kea for DHCP. Anyone else having this issue can get around it by setting permissionsstartonly to true for DHCPD, and copying the bind key to /var/lib/dhcpd in execstartpre. This is a crude imitation of the old behavior with more steps, but it gets the job done. I still don't get the point of running dhcpd as an unprivileged user when it already drops privileges and runs as the user specified by the `-user` flag after reading configs and binding sockets as root.
