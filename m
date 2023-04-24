From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs builds different on my system, compared to inside a docker container
Date: Mon, 24 Apr 2023 18:42:47 +0000
Message-ID: <227804.c1520652897@nixpkgs.nixlore.dev>
In-Reply-To: <227804@nixpkgs.nixlore.dev>
References: <227804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227804#issuecomment-1520652897
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius sure:

```
$ docker run --rm nixos/nix bash -c 'nix-shell -p nix-info --run "nix-info -m"'                                      
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs
 ```

After thinking about that result for a while, I realised the docker image I'm using might be out of date, so I ran `docker pull nixos/nix`, and I did get a different output after running the command a second time:

```
$ docker run --rm nixos/nix bash -c 'nix-shell -p nix-info --run "nix-info -m"'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

nodejs is also pulled from binary cache just fine inside this container also.

I suppose I'm going to have to recompare my derivations with this new `nixos/nix` image, and I'll also look into how to updating my nix-env on my local machine, as on my system its' `2.3.16`, but in the new container its `2.15.0`. I don't know if updating this will make a difference, but I'll try it
