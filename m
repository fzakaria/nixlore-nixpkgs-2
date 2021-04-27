From: "benshaw" <benshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Tue, 27 Apr 2021 04:01:41 +0000
Message-ID: <120352.c827296249@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-827296249
X-GitHub-Login: benshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SCOTT-HAMILTON unsure if this is todo with your work or if there is some other steps required but Im getting an error ```** ERROR ** Could not establish a connection with 'net.openvpn.v3.configuration'```
From my quick research i was able to find this

[> The default configuration for the services assumes a service account openvpn to be present. If it does not exist you should add one ](https://github.com/OpenVPN/openvpn3-linux#adding-the-openvpn-user-and-group-accounts)

But even after following the instructions and adding the user "openvpn" user and "openvpn" group i still get the error.

The only other report i could find of this issue was in arch and there solution was to change the ownership of the app (https://bbs.archlinux.org/viewtopic.php?id=262372) but obviously this wont work in nixos
