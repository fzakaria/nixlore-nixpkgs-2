From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Thu, 28 Apr 2022 14:16:55 +0000
Message-ID: <158486.c1112262895@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1112262895
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing: to use `--nv` on NixOS one _does_ have to at least `--bind /run/opengl-driver,/nix/store`.
We could automate this by adjusting to this part of `apptainer.conf` (`singularity.conf`):

```
  98   │ # BIND PATH: [STRING]
  ...
 107   │ #bind path = /etc/apptainer/default-nsswitch.conf:/etc/nsswitch.conf
 108   │ #bind path = /opt
 109   │ #bind path = /scratch
 110   │ bind path = /etc/localtime
 111   │ bind path = /etc/hosts
```

I don't know if we want to make this default.
We also probably don't want to rebuild `singularity` every time we adjust `singularity.conf`

Also, from what I see the difference between binding `/nix` and `/nix/store` amounts to the latter additionally exposing profiles. For me, this makes my custom shell prompt work inside singularity. Again, can't judge which should be default
