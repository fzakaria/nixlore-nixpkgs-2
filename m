From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Docker plugin support
Date: Sun, 17 Jan 2021 14:06:10 +0000
Message-ID: <109372.c761818109@nixpkgs.nixlore.dev>
In-Reply-To: <109372@nixpkgs.nixlore.dev>
References: <109372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109372#issuecomment-761818109
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that we need dockerTools, because plugins are recommended to run outside of containers anyway.

What is needed is a helper that lets you pull docker plugins from Docker Hub or other sources and an option to build them locally from the file system. If I look at [dockerTools](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix) it's not as simple as just pulling or building an image, those steps need to be simplified to have easy to use function. That's why I proposed extending the functionality from the `dockerTools` because most steps will be quite similar or the same.

---

> conventional systemd services that create a socket in the appropriate location for dockerd to find. See https://docs.docker.com/engine/extend/plugin_api/#systemd-socket-activation (but also consider a `Requires` relation?)

Loki falls in to this category, it creates `/run/docker/plugins/HASH/loki.sock`.

---

> plugins that run locally in docker (not a priority? I may be wrong)

Jenkins seems to use that functionality <https://plugins.jenkins.io/docker-workflow> so there might be a use case for certain users.
