From: "codec" <codec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner docker executor broken since golang 1.20.6
Date: Thu, 27 Jul 2023 09:55:45 +0000
Message-ID: <245365.c1653288644@nixpkgs.nixlore.dev>
In-Reply-To: <245365@nixpkgs.nixlore.dev>
References: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1653288644
X-GitHub-Login: codec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around this issue by using TCP to talk to docker:

```
virtualisation.docker = {
  listenOptions = [
    "/run/docker.sock"
    "127.0.0.1:2375"
  ];
};
```

Pass `host` to your docker runner in `config.toml`:
```
[[runners]]
...
[runners.docker]
...
host = "tcp://127.0.0.1:2375"
```
