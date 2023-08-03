From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner docker executor broken since golang 1.20.6
Date: Thu, 03 Aug 2023 12:26:32 +0000
Message-ID: <245365.c1663893360@nixpkgs.nixlore.dev>
In-Reply-To: <245365@nixpkgs.nixlore.dev>
References: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1663893360
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also override it globally via the `DOCKER_HOST` environment variable [as documented by gitlab-runner](https://docs.gitlab.com/runner/configuration/advanced-configuration.html#the-runnersdocker-section), for example:

```nix
{ ... }:

let
  dockerHost = "127.0.0.1:2375";
in {
  virtualisation.docker.listenOptions = [
    "/run/docker.sock"
    dockerHost
  ];
  systemd.services.gitlab-runner.environment.DOCKER_HOST = "tcp://${dockerHost}";
}
```
