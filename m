From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Tue, 27 Sep 2022 17:50:24 +0000
Message-ID: <188389.rc981546203@nixpkgs.nixlore.dev>
In-Reply-To: <188389.patch.bc307040f3d1@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.patch.bc307040f3d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r981546203
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/git/mirage.nix b/pkgs/development/ocaml-modules/git/mirage.nix
> @@ -0,0 +1,92 @@
> [...]
> +    lwt
> +    mirage-clock
> +    mirage-flow
> +    mirage-random
> +    mirage-time
> +    result
> +    rresult
> +  ];

At `git/mirage.nix`:

Propagated dependencies not listed in META:
* dns
* dns-client
* happy-eyeballs-mirage
* ipaddr
* mirage-random
* rresult

I guess they should be at `buildInputs`.

```
  buildInputs = [
    dns
    dns-client
    happy-eyeballs-mirage
    ipaddr
    mirage-random
    rresult
  ];

  propagatedBuildInputs = [
    git
    mimic
    mimic-happy-eyeballs
    base64
    git-paf
    awa
    awa-mirage
    tls
    tls-mirage
    uri
    hex
    happy-eyeballs
    ca-certs-nss
    mirage-crypto
    ptime
    x509
    cstruct
    tcpip
    domain-name
    fmt
    lwt
    mirage-clock
    mirage-flow
    mirage-time
    result
  ];
```
