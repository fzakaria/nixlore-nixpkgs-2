From: "abyxcos" <abyxcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: don't solicit or accept ipv6 router advertisements if use static addresses
Date: Wed, 08 Feb 2023 22:13:06 +0000
Message-ID: <209045.c1423309171@nixpkgs.nixlore.dev>
In-Reply-To: <209045@nixpkgs.nixlore.dev>
References: <209045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209045#issuecomment-1423309171
X-GitHub-Login: abyxcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches work, thanks. 

After thinking a bit, I would maybe suggest leaving the location after ${cfg.extraConfig} but exposing IPv6rs as a full option (default null) and then change the RS logic to:

(IPv6rs == false) => disabled
(staticIPv6Addresses==true && IPv6rs==null) => disabled
(staticIPv6Addresses==true && IPv6rs==true) => enabled
(staticIPv6Addresses==false && IPv6rs!=false) => enabled
