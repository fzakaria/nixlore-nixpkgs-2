From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman dnsname not working for default network
Date: Fri, 11 Nov 2022 18:25:06 +0000
Message-ID: <200730.c1312047759@nixpkgs.nixlore.dev>
In-Reply-To: <200730@nixpkgs.nixlore.dev>
References: <200730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200730#issuecomment-1312047759
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to reproduce on my system with default network.

Tried with:
```shell
$ sudo podman run --rm -ti --name web1 python:3.10 python -m http.server 8080
$ sudo podman run --rm -ti --name webclient python:3.10 curl -v http://web1:8080
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.16, NixOS, 22.11 (Raccoon), 22.11.20221024.1e684b3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(mark): `""`
 - nixpkgs: `/nix/store/083m43hjhry94cvfmqdv7kjpvsl3zzvi-source`
 ```
 
 I will try with newer nixpkgs and/or `virtualisation.oci-containers` soon.
