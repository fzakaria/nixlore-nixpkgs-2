From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option "restrictNetwork"
Date: Sun, 08 Jan 2023 18:41:16 +0000
Message-ID: <200225.c1374900327@nixpkgs.nixlore.dev>
In-Reply-To: <200225@nixpkgs.nixlore.dev>
References: <200225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200225#issuecomment-1374900327
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Robert Hensing (2023-01-08 14:09:14)
> Could you add a vm test with three nodes, for example
>  - `client`
>  - `server`
>  - `restricted`
> 
> `client` and `restricted` should execute the same code, but on `client` it
> succeeds, whereas on `restricted` it does not.

The option prevents a VM from reaching its host and the outside world.
But it does not prevent a VM from reaching another VM through a virtual
interface. So, `client` and `restricted` would both be able to reach the
`server` VM here.

Is there a way to test whether a VM can reach the test driver host?
