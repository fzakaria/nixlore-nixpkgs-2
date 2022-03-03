From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-geoip: 202202170030 -> 202203020509
Date: Thu, 03 Mar 2022 00:03:50 +0000
Message-ID: <162521.r898310556@nixpkgs.nixlore.dev>
In-Reply-To: <162521@nixpkgs.nixlore.dev>
References: <162521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162521#pullrequestreview-898310556
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

builds and runs in x86_64-linux, no closure impact:
```
2 packages built:
v2ray v2ray-geoip


$ nix-shell /home/kamadorueda/.cache/nixpkgs-review/pr-162521/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-162521]$ v2ray
V2Ray 4.44.0 (V2Fly, a community-driven edition of V2Ray.) Custom (go1.17.7 linux/amd64)
A unified platform for anti-censorship.
2022/03/02 19:01:26 Using config from STDIN
2022/03/02 19:01:26 [Info] main/jsonem: Reading config: stdin:
^C

[nix-shell:~/.cache/nixpkgs-review/pr-162521]$ v2ray --help
Usage of /nix/store/1d51n9fcb6k6h6w5m38w9x6892vgrd1w-v2ray-core-4.44.0/bin/v2ray:
  -c value
    	Short alias of -config
  -confdir string
    	A dir with multiple json config
  -config value
    	Config file for V2Ray. Multiple assign is accepted (only json). Latter ones overrides the former ones.
  -format string
    	Format of input file. (default "json")
  -test
    	Test config file only, without launching V2Ray server.
  -version
    	Show current version of V2Ray.

[nix-shell:~/.cache/nixpkgs-review/pr-162521]$ v2ctl
Unknown command:

v2ctl <command>
Available commands:
    uuid 			 {Generate new UUID [v2ctl uuid]}
    verify 			 {Verify if a binary is officially signed. [v2ctl verify --sig=<sig-file> file... Verify the file officially signed by V2Ray.]}
    api 			 {Call V2Ray API [v2ctl api [--server=127.0.0.1:8080] Service.Method Request Call an API in an V2Ray process. The following methods are currently supported: 	LoggerService.RestartLogger 	StatsService.GetStats 	StatsService.QueryStats API calls in this command have a timeout to the server of 3 seconds. Examples: v2ctl api --server=127.0.0.1:8080 LoggerService.RestartLogger ''  v2ctl api --server=127.0.0.1:8080 StatsService.QueryStats 'pattern: "" reset: false' v2ctl api --server=127.0.0.1:8080 StatsService.GetStats 'name: "inbound>>>statin>>>traffic>>>downlink" reset: false' v2ctl api --server=127.0.0.1:8080 StatsService.GetSysStats '']}
    cert 			 {Generate TLS certificates. [v2ctl cert [--ca] [--domain=v2fly.org] [--expire=240h] Generate new TLS certificate --ca The new certificate is a CA certificate --domain Common name for the certificate --expire Time until certificate expires. 240h = 10 days.]}
    config 			 {merge multiple json config [v2ctl config config.json c1.json c2.json <url>.json]}
    fetch 			 {Fetch resources [v2ctl fetch <url>]}
    tlsping 			 {Ping the domain with TLS handshake [v2ctl tlsping <domain> --ip <ip>]}```

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
