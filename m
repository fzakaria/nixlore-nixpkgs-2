From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx + acme TLS-ALPN-01 challenge
Date: Thu, 01 Oct 2020 21:31:37 +0000
Message-ID: <99331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99331
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am unable to use the standard HTTP challenge (my ISP blocks port 80) and I do not have a DNS provider with an API allowing me to use the DNS challenges. I would like to use the TLS-ALPN-01 challenge, as it only requires port 443.

### Steps to reproduce

Snippet from `configuration.nix`:
```
services.nginx = {
	enable = true;

	recommendedGzipSettings = true;
	recommendedOptimisation = true;
	recommendedProxySettings = true;
	recommendedTlsSettings = true;
	sslCiphers = "AES256+EECDH:AES256+EDH:!aNULL";

	commonHttpConfig = ''
map $ssl_preread_alpn_protocols $tls_port {
	~\bacme-tls/1\b 10443;
	default 443;
}
'';

	virtualHosts."mydomain.com" = {
		addSSL = true;
		enableACME = true;

		extraConfig = ''
proxy_buffering off;
ssl_preread on;
'';
		locations."/".extraConfig = ''
proxy_pass http://127.0.0.1:9001;
proxy_redirect http:// https://;
proxy_http_version 1.1;
proxy_set_header Host $host;
proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
proxy_set_header Upgrade $http_upgrade;
proxy_set_header Connection $connection_upgrade;
'';
	};
};

security.acme.email = "me@mydomain.com";
security.acme.acceptTerms = true;
security.acme.certs."mydomain.com".extraLegoFlags = ["--tls" "--tls.port" ":10443"];
```

As you can see, I added `--tls --tls.port :10443` to the lego configs, and attempted to forward TLS-ALPN traffic to port 10443 [using these instructions](https://github.com/dehydrated-io/dehydrated/blob/master/docs/tls-alpn.md#example-nginx-config). However, with this config, I'm getting the nginx error `"ssl_preread" directive is not allowed here` on start. The ideal structure provided at the link above is:

```
stream {
  map $ssl_preread_alpn_protocols $tls_port {
    ~\bacme-tls/1\b 10443;
    default 443;
  }

  server {
    listen 443;
    listen [::]:443;
    proxy_pass 10.13.37.42:$tls_port;
    ssl_preread on;
  }
}
```

whereas my config rendered by nix has a top-level `http {}` block instead of a `stream {}` block, which I assume is causing this error when nginx starts. From what I see in the [nginx config renderer](https://github.com/NixOS/nixpkgs-channels/blob/nixos-20.09/nixos/modules/services/web-servers/nginx/default.nix) it would be a major rework to get a `stream` block at the top, no? Any ideas?

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 5.4.66, NixOS, 20.09.git.3b8ddb2f1ee (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99331
