From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 3.4.4 -> 4.0.1
Date: Thu, 17 Feb 2022 01:48:04 +0000
Message-ID: <160410.c1042486254@nixpkgs.nixlore.dev>
In-Reply-To: <160410@nixpkgs.nixlore.dev>
References: <160410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160410#issuecomment-1042486254
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm planning to keep this PR simple and only address necessary issues.~~

Seems almost everything is necessary.

Things to do in follow up PRs:
- new network stack (`aardvark-dns`/`netavark`)
  - packages added in #156800
- `CONTAINERS_HELPER_BINARY_DIR` for darwin
  - https://github.com/NixOS/nixpkgs/pull/161130
  - ~~(may be useful on linux with a `symlinkJoin` for the other binaries as well?)~~ only works for some binaries
- `podman-mac-helper` (sockets on darwin)
  - defaults to `/usr/local` in plist
  - `sudo ./bin/darwin/podman-mac-helper install --prefix /opt` > `<string>/opt/podman/helper/zowoq/podman-mac-helper</string>`
  - `podman machine` also print this message:
```
The system helper service is not installed; the default Docker API socket
address can't be used by podman. If you would like to install it run the
following command:

        sudo /nix/store/dwhmswlgc0khjhyiak9v2fbs943dg4dl-podman-4.0.0/bin/podman-mac-helper install
```
___

https://github.com/containers/podman/releases/tag/v4.0.0

> Podman has seen an extensive rewrite of its network stack to add support for Netavark, a new tool for configuring container networks, in addition to the existing CNI stack. Netavark will be default on new installations when it is available.

> The network backend to use can be now be specified in containers.conf via the network_backend field. Please note that it is not recommended to switch backends while containers exist, and a system reboot is recommended after doing so.

> Podman v4.0 will perform several schema migrations in the Podman database when it is first run. These schema migrations will cause Podman v3.x and earlier to be unable to read certain network configuration information from the database, so downgrading from Podman v4.0 to an earlier version will cause containers to lose their static IP, MAC address, and port bindings.

> All endpoints of the Docker-compatible API now enforce that all image shortnames will be resolved to the Docker Hub for improved Docker compatibility. This behavior can be turned off via the compat_api_enforce_docker_hub option in containers.conf

> Rootless port forwarding using the rootlessport port forwarder is now handled by a separate binary, not Podman itself, which results in significantly reduced memory usage
