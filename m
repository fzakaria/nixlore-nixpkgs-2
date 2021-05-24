From: "okanua" <okanua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Mon, 24 May 2021 01:01:07 +0000
Message-ID: <124215.c846664818@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-846664818
X-GitHub-Login: okanua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also have what appears to be the same problem . I updated my flake today (also on unstable), and since doing so I am unable to rebuild and switch. I get the following error:

```
error: builder for '/nix/store/b2h9l993pxf6r2rib50v72ryy8kkz6dl-user-environment.drv' failed with exit code 1;
       last 2 log lines:
> created 332 symlinks in user environment
> install-info: Cannot allocate memory for gzip -d
       For full logs, run 'nix log /nix/store/b2h9l993pxf6r2rib50v72ryy8kkz6dl-user-environment.drv'.
error: 1 dependencies of derivation '/nix/store/9af961nx18fbljiaqi8y0gdv0ixpyff1-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6yv7lrlzgbxyq8w9d18r8w4zwciq60pn-nixos-system-noddo-21.05.20210523.900115a.drv' failed to build
error: getting status of '/tmp/nixos-rebuild.6bYmNV/result': No such file or directory
```

Likewise, I do not believe this to be an actual OOM. Using a VM with 4GB RAM. Fresh startup with RAM usage sitting at ~500MB. Memory usage on htop doesn't go above 1.35GB. The same config, previously working before updating flake, was fine on a VM with only 3GB...
