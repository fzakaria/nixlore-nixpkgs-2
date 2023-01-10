From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option "restrictNetwork"
Date: Tue, 10 Jan 2023 13:41:59 +0000
Message-ID: <200225.c1377304108@nixpkgs.nixlore.dev>
In-Reply-To: <200225@nixpkgs.nixlore.dev>
References: <200225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200225#issuecomment-1377304108
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Roosemberth Palacios (2023-01-10 06:58:14)
> Idea: Create a [SLiRP](https://wiki.qemu.org/Documentation/
> Networking#User_Networking_.28SLIRP.29) network that subsequent VMs can join:
> [...]

If I understand this correctly, this seems equivalent to what the test-driver
does to connect the different VMs together in their `virtualisation.vlans`.

Issue is that this would still be inter-VMs network, not host and outside world
networking, and thus not covered by the `restrict` flag that we want to test.
