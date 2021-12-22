From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dhcpcd update breaks dhcpcd if Graphene's hardened_malloc is used
Date: Wed, 22 Dec 2021 10:54:26 +0000
Message-ID: <151696.c999479761@nixpkgs.nixlore.dev>
In-Reply-To: <151696@nixpkgs.nixlore.dev>
References: <151696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151696#issuecomment-999479761
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the logs you posted look a little bit like dhcpcd is running into a timeout acquiring a lease. we tested acquiring leases against nonexistant dhcp servers, but dhcpcd didn't fail in that case but merely fell back to IPv4LL. the messages you linked have a very truncated log of events, do you still have those journals? the full log text of the dhcpcd unit from boot to failure would be very helpful.

if you're adventurous: are you willing to set the service timeout higher (`systemd.services.dhcpcd.serviceConfig.TimeoutStartSec = "5min"`) and see what happens? not sure that would do anything without more logs to analyze, but it *does* look like systemd is killing dhcpcd for service timeout reasons and eventually gives up on restarting it.
