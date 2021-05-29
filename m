From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Sat, 29 May 2021 12:34:22 +0000
Message-ID: <120352.c850825653@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-850825653
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you add a ./configure flag. You might want to add --enable-bash-completion. To prepare for the Data Channel Offload support (ovpn-dco kernel module), you would need --enable-dco. This does not provide the kernel module itself, though.

If you want to support AWS VPC integration, you can also add --enable-addon-aws.  A bit more configuration steps are needed before this service is started, but it pushes VPN routes to the AWS VPC to allow the VPN client to act as a router to the networks available via the VPN.

 Finally, you can speed up building by adding --disable-build-test-progs. These test programs are not installed, and are more useful for various testing approaches and debugging and not something end-users would need to use.
