From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner docker executor broken since golang 1.20.6
Date: Thu, 03 Aug 2023 13:51:38 +0000
Message-ID: <245365.c1664023418@nixpkgs.nixlore.dev>
In-Reply-To: <245365@nixpkgs.nixlore.dev>
References: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1664023418
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my workaround (thanks for @codec @chvp @yayayayaka):

```nix
  #Workaround of https://github.com/NixOS/nixpkgs/issues/245365
  virtualisation.docker.listenOptions = [ "/run/docker.sock" "127.0.0.1:2375" ];
  systemd.services.gitlab-runner.environment.DOCKER_HOST = "tcp://127.0.0.1:2375";
  networking.proxy.allProxy = null; #Workaround of https://github.com/docker-archive/toolbox/issues/539
```

you might need `networking.proxy.allProxy = null;` or similar thing if you got the "proxy: unknown scheme: http" issue.
