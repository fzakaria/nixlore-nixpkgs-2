From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: container dns not resolving
Date: Thu, 13 Jun 2024 08:27:52 +0000
Message-ID: <226365.c2164985192@nixpkgs.nixlore.dev>
In-Reply-To: <226365@nixpkgs.nixlore.dev>
References: <226365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226365#issuecomment-2164985192
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, @sedlund! Your comment made me realize that we don’t have to explicitly open a port in the firewall anymore. The module has been doing that implicitly if dns_enabled = true since the following commit has been merged: https://github.com/NixOS/nixpkgs/commit/38b27787654a6a8d429776bc91243cc2eb4dbb4c. Works with NixOS 23.11 and 24.05.

To further explain, on non default networks such as those created with `podman network create example-network` you still need to open the ports for the specific network interface podman creates for `example-network-interface` or open the firewall port indiscriminately which will work but not the best way to go about it.

An option to create networks within the container options would probably solve this issue as well.

Thanks for reminding me this exists, at the time this issue was created I was quite frustrated trying to figure out what broke between releases and it jogged my memory to mention we might need another option which could also be used for whatever backend is being used for container networking.
