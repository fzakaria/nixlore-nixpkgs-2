From: "jtara1" <jtara1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.docker.rootless.daemon.settings is not working
Date: Sat, 23 Nov 2024 01:53:47 +0000
Message-ID: <258141.c2495206063@nixpkgs.nixlore.dev>
In-Reply-To: <258141@nixpkgs.nixlore.dev>
References: <258141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258141#issuecomment-2495206063
X-GitHub-Login: jtara1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use docker TCP API. I think I briefly tried a while ago then found an alternative solution for what I was doing.

I'd check the logs and the daemon.json that got loaded according to the systemd service.

```shell
systemctl # query for docker in systemd services, sockets, etc.
/docker
q

# Look at details. Is it started and running without error? Are there errors in the logs?
systemctl status docker.service
q
conf=/nix/store/4i8frvnixstorehash-daemon.json
cat $conf
```

Is daemon.json matching what's defined in nix module?
