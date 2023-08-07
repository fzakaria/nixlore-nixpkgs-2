From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner docker executor broken since golang 1.20.6
Date: Mon, 07 Aug 2023 08:52:19 +0000
Message-ID: <245365.c1667460763@nixpkgs.nixlore.dev>
In-Reply-To: <245365@nixpkgs.nixlore.dev>
References: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1667460763
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only workaround I came up with so far was to rebuild gitlab-runner with Go 1.20.5 (which has security implications and would not recommend).

https://gitlab.com/gitlab-org/gitlab-runner/-/issues/36051#note_1494022403

Formally the go support is only up to 1.20.5


By the way,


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

Seems to not work for me. Im still getting 

```
ERROR: Job failed (system failure): prepare environment: http: invalid Host header (exec.go:71:0s). Check https://docs.gitlab.com/runner/shells/index.html#shell-profile-loading for more information

```
