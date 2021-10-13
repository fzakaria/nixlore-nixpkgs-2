From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 18:22:12 +0000
Message-ID: <141549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Docker has quite a few configuration options. You can see them here: https://docs.docker.com/engine/reference/commandline/dockerd/#daemon-configuration-file

Some of these can be set using command-line options and thus using `virtualisation.docker.extraOptions`, but some of them are only available using the JSON configuration file. One example is `log-opts`.

In addition, serializing `types.anything` to JSON results in a nicer way to configure docker. For comparison:

```
extraOptions = "--ipv6 --fixed-cidr-v6 fd00::/80";
```
with:
```
daemon.settings = {
  ipv6 = true;
  "fixed-cidr-v6" = "fd00::/80";
};
```

This also allows the use of the mk* functions in order to modularize the configuration better.

Do note that anyone who has created `/etc/docker/daemon.conf` in the past to configure Docker ad-hoc must now migrate this configuration to NixOS's configuration. I have added a incompatibility note in the release notes.

###### Things done

I cherry-picked this commit to an older revision that I was able to build. I ran the docker tests:

```
nix-build nixos/tests/docker.nix
```

I confgured my system using:
```
  virtualisation.docker = {
    enable = true;
    daemon.settings = {
      ipv6 = true;
      "fixed-cidr-v6" = "fd00::/80";
    };
  };
```

I switched my system:

```
nix flake update --override-input nixpkgs $HOME/projects/nixpkgs && sudo nixos-rebuild --flake . switch
```

After that, the systemd service looks as follows:

```
$ systemctl is-active docker
active
$ systemctl cat docker
...
ExecStart=/nix/store/5m6801fx87daw9cd63dkii7qv998647s-docker-20.10.9/bin/dockerd \
  --config-file=/nix/store/pi1kc96nflwhaxzzfx295ds93j2fsh2p-daemon.json \
  

```

The config file looks as follows:

```
$ cat /nix/store/pi1kc96nflwhaxzzfx295ds93j2fsh2p-daemon.json                                                       
{
  "fixed-cidr-v6": "fd00::/80",
  "group": "docker",
  "hosts": [
    "fd://"
  ],
  "ipv6": true,
  "live-restore": true,
  "log-driver": "journald"
}
```

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141549
base-commit: 93080703881acdfebffd39d9dc5e2031b3efd4db
