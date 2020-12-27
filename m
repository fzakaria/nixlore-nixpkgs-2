From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: fix sha256 hash
Date: Sun, 27 Dec 2020 17:26:00 +0000
Message-ID: <107736.c751494020@nixpkgs.nixlore.dev>
In-Reply-To: <107736@nixpkgs.nixlore.dev>
References: <107736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107736#issuecomment-751494020
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even when I move the path that it complains about beforehand:

```
[root@host ~]# mv /opt/facebook/nix/store/mcll1q71rick2kpk0pldabmfby6c9jr6-source /opt/facebook/nix/store/ignorethis
```

I get this:
```
Installing bash-completion
warning: there are multiple derivations named 'bash-completion-2.11'; using the first one
installing 'bash-completion-2.11'
these derivations will be built:
  /opt/facebook/nix/store/97d8xqazgby3ixs3nwh7zkxvvvvd81h5-source.drv
  /opt/facebook/nix/store/0a47s51fyw0iymyli5y7009r49z80lfp-bash-completion-2.11.drv
building '/opt/facebook/nix/store/97d8xqazgby3ixs3nwh7zkxvvvvd81h5-source.drv'...

trying https://github.com/scop/bash-completion/archive/2.11.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   126  100   126    0     0    402      0 --:--:-- --:--:-- --:--:--   402
100  349k    0  349k    0     0   232k      0 --:--:--  0:00:01 --:--:--  738k
unpacking source archive /private/var/folders/1c/pv33w80d0_n7w14hwrj92p30000xbj/T/nix-build-source.drv-0/2.11.tar.gz
hash mismatch in fixed-output derivation '/opt/facebook/nix/store/mcll1q71rick2kpk0pldabmfby6c9jr6-source':
  wanted: sha256:0m3brd5jx7w07h8vxvvcmbyrlnadrx6hra3cvx6grzv6rin89liv
  got:    sha256:1kyj62wp4sd8629r1gx5ggnkkjfkwvggj98d6cwlx14y3iri0l87
cannot build derivation '/opt/facebook/nix/store/0a47s51fyw0iymyli5y7009r49z80lfp-bash-completion-2.11.drv': 1 dependencies couldn't be built
error: build of '/opt/facebook/nix/store/0a47s51fyw0iymyli5y7009r49z80lfp-bash-completion-2.11.drv' failed
```

I wonder if the issue is the "warning: there are multiple derivations named 'bash-completion-2.11'; using the first one" line?
