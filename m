From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `dhcpServerStaticLeaseConfig` option
Date: Tue, 30 Nov 2021 10:32:17 +0000
Message-ID: <145183.c982503962@nixpkgs.nixlore.dev>
In-Reply-To: <145183@nixpkgs.nixlore.dev>
References: <145183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145183#issuecomment-982503962
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently, the client has to set ClientIdentifier= to mac; the default is duid

Ah. https://datatracker.ietf.org/doc/html/rfc4361#section-6.3 suggests "DHCPv4 servers MAY use administrator-supplied values for chaddr and htype to identify the client in the case where the administrator is assigning a fixed IP address to the client, even if the client sends a client identifier option."

It seems like systemd-networkd-dhcpserver chooses not to implement that `MAY`, which then doesn't manage to identify the systemd DHCP client which uses DUID as the default client identifier (option 61).

Though that's a bit inconvenient, I think the intent here is that folks move to DUID-based identifiers.

Regardless, this PR LGTM. Good to see a test being added for it, and finding this issue!
