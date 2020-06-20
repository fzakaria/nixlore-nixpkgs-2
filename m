From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] influxdb,lexicon: fix builds
Date: Sat, 20 Jun 2020 20:47:44 +0000
Message-ID: <91180.c647043770@nixpkgs.nixlore.dev>
In-Reply-To: <91180@nixpkgs.nixlore.dev>
References: <91180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91180#issuecomment-647043770
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

```
https://github.com/NixOS/nixpkgs/pull/91180
6 package failed to build:
ape python37Packages.nvchecker python37Packages.sunpy python38Packages.nvchecker python38Packages.sunpy qutebrowser

21 package were built:
lexicon python27Packages.influxdb python27Packages.requests-file python27Packages.tldextract python37Packages.aioftp python37Packages.graphite_api python37Packages.influxdb python37Packages.influxgraph python37Packages.parfive python37Packages.requests-file python37Packages.structlog python37Packages.tldextract python38Packages.aioftp python38Packages.graphite_api python38Packages.influxdb python38Packages.influxgraph python38Packages.parfive python38Packages.requests-file python38Packages.structlog python38Packages.tldextract sewer
```
```
[nix-shell:~/.cache/nix-review/pr-91180]$ nix run nixpkgs.influxdb
[2 copied (168.6 MiB), 32.7 MiB DL]
[craig@samwise:~/.cache/nix-review/pr-91180]$ influxd &
[...]
[craig@samwise:~/.cache/nix-review/pr-91180]$ python3
Python 3.8.3 (default, May 13 2020, 19:59:26) 
[GCC 9.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import influxdb
>>> c = influxdb.client.InfluxDBClient()
>>> c.ping()
[httpd] ::1 - root [20/Jun/2020:21:37:50 +0100] "GET /ping HTTP/1.1" 204 0 "-" "python-requests/2.23.0" e8837e13-b335-11ea-8002-e0d55ee7fa14 43
'1.8.0'
```
```
[nix-shell:~/.cache/nix-review/pr-91180-1]$ lexicon --help
usage: lexicon [-h] [--version] [--delegated DELEGATED] [--config-dir CONFIG_DIR]
```
