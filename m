From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: If a certificate is provisioned with DNS-01 rather than HTTP-01 challenge, nginx still creates the HTTP-01 challenge endpoint
Date: Wed, 31 May 2023 05:35:42 +0000
Message-ID: <235128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235128
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Even though my certificates are provisioned using DNS-01 challenge, nginx still produces `./well-known/acme_challenge`:

```
	server {
		listen 0.0.0.0:80 ;
		listen [::0]:80 ;
		server_name example.com ;
		# Rule for legitimate ACME Challenge requests (like /.well-known/acme-challenge/xxxxxxxxx)
		# We use ^~ here, so that we don't check any regexes (which could
		# otherwise easily override this intended match accidentally).
		location ^~ /.well-known/acme-challenge/ {
			root /var/lib/acme/acme-challenge;
			auth_basic off;
		}
		location / {
			proxy_pass http://localhost:3255;
		}
```

(it's added for `:443` as well)

https://github.com/NixOS/nixpkgs/blob/5521be288c7729e1653baddce52b8450dca1a4f1/nixos/modules/services/web-servers/nginx/default.nix#L365-L380

It is enabled when `(vhost.enableACME || vhost.useACMEHost != null)`, but this is true for DNS-01 validation as well.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup `security.acme.certs."example.com"` with `dnsProvider`/`credentialsFile` as in [51.5. Configuring ACME for DNS Validation](https://nixos.org/manual/nixos/stable/index.html#module-security-acme-config-dns).
2. Create a nginx virtualhost for example.com with `useACMEHost = "example.com"`
3. Observe generated output.

### Expected behavior
`/.well-known/acme-challenge` location in nginx is absent if DNS-01 verification is used.

### Screenshots
n/a

### Additional context
nil

### Notify maintainers

@NixOS/acme

### Metadata
(probably irrelevant, it's pushed with colmena)
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.11 (Tapir), 23.11pre489540.58c85835512`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235128
