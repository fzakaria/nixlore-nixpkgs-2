From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] tor-insecure: new service, based on tor
Date: Sat, 30 Oct 2021 18:09:56 +0000
Message-ID: <143875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143875
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

continue #48625 

this is just a quick draft

is this a good way to refactor the tor service? better ideas?

i moved `nixos/modules/services/security/tor.nix` to `tor-service-factory.nix`

and i call the "tor-service-factory" from `tor.nix` and `tor-insecure.nix`

## Motivation for this change

copy-paste from #48625 

> If the configuration doesn't enable Tor client features,
> generate a configuration file that explicitly includes this disabling
> to allow such non-anonymous hidden services to be created

both should be possible

i mean, i want to use tor to both

* provide non-anonymous hidden services with `HiddenServiceSingleHopMode = true`
* have an anonymous system-wide tor client with the usual 3 hops

seems like this requires running two separate tor daemons

> One tor daemon could run in a nixos container with port forwarding.

sounds too complicated ...

the non-anonymous tor daemon is not listening (`SocksPort 0`)
but needs to connect to local servers (http server, etc)

it just needs a separate `DataDirectory`, for example `/var/lib/tor_insecure`
and `HiddenServiceDir /var/lib/tor_insecure/onion/service-name`

to clarify, the "insecure" mode of tor is useful for NAT punching

* [Non Anonymous Onion Encryption and NAT Traversal](https://www.whonix.org/wiki/Non_Anonymous_Onion_Encryption_and_NAT_Traversal)
* [Can NAT traversal be Tor's killer feature?](https://news.ycombinator.com/item?id=12230897)
* [Direct onion services over Tor](https://lwn.net/Articles/640295/)

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143875
base-commit: 17f73e226198a511a74a953758ceed6efdad9444
