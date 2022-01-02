From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: Allow raw JSON configs
Date: Sun, 02 Jan 2022 15:05:18 +0000
Message-ID: <153142.c1003729370@nixpkgs.nixlore.dev>
In-Reply-To: <153142@nixpkgs.nixlore.dev>
References: <153142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153142#issuecomment-1003729370
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came here to look for this exact issue. I have a JSON config from another setup which works when not having to specify `-- adapter caddyfile`. 

Of course it fails validation when adapter is caddyfile.

```bash
$ /nix/store/phvp6cra0iv95z764hib37nn9zg7id8w-caddy-2.4.6/bin/caddy validate --config /etc/nixos/caddy.json --adapter caddyfile
\2022/01/02 14:59:54.360        INFO    using provided configuration    {"config_file": "/etc/nixos/caddy.json", "config_adapter": "caddyfile"}
validate: adapting config using caddyfile: /etc/nixos/caddy.json:84 - Error during parsing: Unexpected EOF
```

But passes fine when adapter parameter is omitted.

```bash
$ /nix/store/phvp6cra0iv95z764hib37nn9zg7id8w-caddy-2.4.6/bin/caddy validate --config /etc/nixos/caddy.json
2022/01/02 14:59:58.252 INFO    using provided configuration    {"config_file": "/etc/nixos/caddy.json", "config_adapter": ""}
2022/01/02 14:59:58.258 INFO    http    enabling automatic HTTP->HTTPS redirects        {"server_name": "srv0"}
2022/01/02 14:59:58.266 INFO    tls.cache.maintenance   started background certificate maintenance    {"cache": "0x4000213110"}
2022/01/02 14:59:58.268 INFO    tls.cache.maintenance   stopped background certificate maintenance    {"cache": "0x4000213110"}
Valid configuration
```

So I would be in favour of a PR that only specifies `adapter` when it is != `caddyfile`.
