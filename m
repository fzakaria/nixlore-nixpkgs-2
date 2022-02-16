From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: init at 1.2.13
Date: Wed, 16 Feb 2022 12:57:53 +0000
Message-ID: <160251.r884480585@nixpkgs.nixlore.dev>
In-Reply-To: <160251@nixpkgs.nixlore.dev>
References: <160251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160251#pullrequestreview-884480585
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs says that you should have `docker` or `podman` installed. 

```
Supported container managers
distrobox can run on either podman or docker

It depends either on podman configured in rootless mode or on docker configured without sudo (you're in the docker group)

Minimum podman version: 2.1.0
Minimum docker version: 18.06.1Supported container managers
distrobox can run on either podman or docker

It depends either on podman configured in rootless mode or on docker configured without sudo (you're in the docker group)

Minimum podman version: 2.1.0
Minimum docker version: 18.06.1
```

The scripts are written for Bash. Bash should also be added to the runtime requirements. I guess that a lot of people are running with a different shell.

It also looks like that you have to patch the path to the core utilities (`grep`, `find`, etc.) in the scripts.
