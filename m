From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNDC does not work for bind+dhcpd setups on NixOS 22.05
Date: Wed, 01 Jun 2022 06:48:02 +0000
Message-ID: <175624.c1143182457@nixpkgs.nixlore.dev>
In-Reply-To: <175624@nixpkgs.nixlore.dev>
References: <175624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175624#issuecomment-1143182457
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Makes sense. But it would be nice to fix at the module level. 

Do you mean the bind module? If this is a standard setup, yes, we may add an option to configure named and setting that file permissions.

If you mean reverting dhcpd to running as root, no. This is working an intended: I've enabled the systemd hardening options for dhcpd as part of the trend of reducing the amount of services running with elevated privileges.
