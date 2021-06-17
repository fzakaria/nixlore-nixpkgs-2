From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpython: enable conservative performance improvement that doesn't harm reproducibility
Date: Thu, 17 Jun 2021 19:09:32 +0000
Message-ID: <124416.c863495471@nixpkgs.nixlore.dev>
In-Reply-To: <124416@nixpkgs.nixlore.dev>
References: <124416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124416#issuecomment-863495471
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked on top of https://github.com/NixOS/nixpkgs/commit/43362bd872ee56f7c3c391e84d7bfaf900de7f93 I get consistent results across two aarch64 hosts.

RaspberryPi 4

```
[root@dione:/etc/nixos/nixpkgs]# nix-build -A python38
/nix/store/5z6lghw3lv7h2svm0bmrrvkayvp2ibmc-python3-3.8.9
[root@dione:/etc/nixos/nixpkgs]# nix-hash /nix/store/5z6lghw3lv7h2svm0bmrrvkayvp2ibmc-python3-3.8.9
a4090f468533d4f8f6bae43fa15fd072
```

Oracle Cloud Ampere A1 VM

```
[root@pallas:/etc/nixos/nixpkgs]# nix-build -A python38
/nix/store/5z6lghw3lv7h2svm0bmrrvkayvp2ibmc-python3-3.8.9
[root@pallas:/etc/nixpkgs]# nix-hash /nix/store/5z6lghw3lv7h2svm0bmrrvkayvp2ibmc-python3-3.8.9
a4090f468533d4f8f6bae43fa15fd072
```
