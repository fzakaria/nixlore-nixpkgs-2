From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Docker plugin support
Date: Thu, 14 Jan 2021 15:25:32 +0000
Message-ID: <109372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109372
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Currently, you can only create docker containers. What's missing in the dockerTools is support to install and build [plugins](https://grafana.com/docs/loki/latest/clients/docker-driver/) and some way to add them to the docker runtime as a package.

A typical use case for this is to use the [Grafana Loki docker-driver](https://grafana.com/docs/loki/latest/clients/docker-driver/) to directly aggregate docker log output into [Grafana Loki](https://grafana.com/oss/loki/).

End result something like this:
```nix
virtualisation.docker = {
  enable = true;
  plugins = with pkgs.dockerPlugins; [ loki ];
}
```

**Metadata**

* homepage URL: [Grafana](https://grafana.com/)
* source URL: [Grafana Loki docker-driver](https://github.com/grafana/loki/blob/master/cmd/docker-driver/README.md)
* license: [Apache License 2.0](https://github.com/grafana/loki/blob/master/LICENSE)
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109372
