From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option "restrictNetwork"
Date: Thu, 12 Jan 2023 17:27:06 +0000
Message-ID: <200225.c1380758526@nixpkgs.nixlore.dev>
In-Reply-To: <200225@nixpkgs.nixlore.dev>
References: <200225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200225#issuecomment-1380758526
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be the correct way to run this on the host?

Anything that works I'd say. `os.system()` or spawning the thing in a separate thread.
I don't think we need a special method for this. cc @tfc

> How would one also get an internally routable IP address within the sandbox,

I suppose only the loopback interface may be suitable for this. Is it possible for qemu's internal networking to perform NAT to expose the host loopback interface as a different address to the VMs? 

The wiki seems to suggest that the loopback interface is treated no differently by the option:

> You can isolate the guest from the host (and broader network) using the `restrict` option.
