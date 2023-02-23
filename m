From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kaniko
Date: Thu, 23 Feb 2023 14:54:44 +0000
Message-ID: <216542.c1441928220@nixpkgs.nixlore.dev>
In-Reply-To: <216542@nixpkgs.nixlore.dev>
References: <216542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216542#issuecomment-1441928220
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI you can do the following to build a container with kaniko in it. Use the kaniko executor on your host system (outside of containers) [at your own risk](https://github.com/GoogleContainerTools/kaniko/tree/main#running-kaniko)
```
# nix bundle --bundler github:NixOS/bundlers#toDockerImage nixpkgs#kaniko
# docker load < kaniko-1.9.1.tar.gz
# docker run kaniko-1.9.1:latest executor --xyz
```
Note that you may need to build a container with kaniko/executor + credential helpers

https://github.com/GoogleContainerTools/kaniko/blob/main/deploy/Dockerfile#L52-L56
