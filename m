From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: validate config at build time
Date: Sat, 24 Dec 2022 08:22:22 +0000
Message-ID: <205561.c1364486489@nixpkgs.nixlore.dev>
In-Reply-To: <205561@nixpkgs.nixlore.dev>
References: <205561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205561#issuecomment-1364486489
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with https://github.com/NixOS/nixpkgs/pull/207413 there are still other issues if your nginx has secrets:

```
validated-nginx.conf> nginx: configuration file /etc/nginx.conf test failed
error: build of '/nix/store/95x32m0621fxbpkwn21z5h8zw85k7d1x-validated-nginx.conf.drv' on 'ssh-ng://nix@ryan.dse.in.tum.de' failed: builder for '/nix/store/95x32m0621fxbpkwn21z5h8zw85k7d1x-validated-nginx.conf.drv' failed with exit code 1;
       last 8 log lines:
       > nginx config validation failed.
       > config was /nix/store/p68y009kly52wrkamjwsv58msp6cy980-nginx.conf.
       > in case of false positive, set `services.nginx.validateConfig` to false.
       > nginx output:
       > /nix/store/mgn3zckncarpmswhv9vn57i43f0rn2jr-nginxWithResolver: line 3: cannot redirect standard input from /dev/null: No such file or directory
       > 8::1            foo.bar
       > nginx: [emerg] BIO_new_file("/var/lib/dhparams/nginx.pem") failed (SSL: error:80000002:system library::No such file or directory:calling fopen(/var/lib/dhparams/nginx.pem, r) error:10000080:BIO routines::no such file)
       > nginx: configuration file /etc/nginx.conf test failed
       For full logs, run 'nix log /nix/store/95x32m0621fxbpkwn21z5h8zw85k7d1x-validated-nginx.conf.drv'.
```

```
error: build of '/nix/store/v8r4s5rkc6l2q1gqxfgi3j6drwky1bk3-validated-nginx.conf.drv' on 'ssh-ng://nix@ryan.dse.in.tum.de' failed: builder for '/nix/store/v8r4s5rkc6l2q1gqxfgi3j6drwky1bk3-validated-nginx.conf.drv' failed with exit code 1;
       last 8 log lines:
       > nginx config validation failed.
       > config was /nix/store/9kls1g005iry35f8d91irjh73nr5xyv9-nginx.conf.
       > in case of false positive, set `services.nginx.validateConfig` to false.
       > nginx output:
       > /nix/store/mgn3zckncarpmswhv9vn57i43f0rn2jr-nginxWithResolver: line 3: cannot redirect standard input from /dev/null: No such file or directory
       > 8::1            foo.bar
       > nginx: [emerg] open() "/run/secrets/nginx-secure-link" failed (2: No such file or directory) in /etc/nginx.conf:522
       > nginx: configuration file /etc/nginx.conf test failed
       For full logs, run 'nix log /nix/store/v8r4s5rkc6l2q1gqxfgi3j6drwky1bk3-validated-nginx.conf.drv'.
```

I would suggest to disable validation by default until we have a baseline.
