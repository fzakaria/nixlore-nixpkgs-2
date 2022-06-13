From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need guidance for fixing dict network dictionary lookup for users properly.
Date: Mon, 13 Jun 2022 09:19:32 +0000
Message-ID: <142363.c1153680241@nixpkgs.nixlore.dev>
In-Reply-To: <142363@nixpkgs.nixlore.dev>
References: <142363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142363#issuecomment-1153680241
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should do the following:

1. create a `programs.dict` with `enable` and `servers` options
2. if `services.dictd.enable` then add the local server to the default list
3. otherwise use `server dict.org`
4. write out `/etc/dict.conf` using `environment.etc."dict.conf".text` based on the server list (then `~/.dict.conf` isn't needed)

The reason for the `sysconfdir` change was that dictd would otherwise look in `/nix/store/blablalba/etc` which is of course rather pointless.
