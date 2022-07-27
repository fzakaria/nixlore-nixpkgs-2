From: "kremovtort" <kremovtort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `curl` called by nix doesn't respect `$NIX_CURL_FLAGS`
Date: Wed, 27 Jul 2022 17:58:06 +0000
Message-ID: <183124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183124
X-GitHub-Login: kremovtort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nix commands (nix-channel, nix-env) don't respect `NIX_CURL_FLAGS` environment variable, so when I try to set curl flag '-k' it doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `export NIX_CURL_FLAGS=<add some flag>`
2. call `nix-env -iA nixpkgs.<package>` and see that curl doesn't respect it

### Expected behavior
When I set NIX_CURL_FLAGS=-k then nix commands don't fail with `SSH remote key was not OK (60)`

### Additional context
I'm trying to use nix on macos under anyconnect VPN. But I'm getting error:
```
warning: error: unable to download 'https://cache.nixos.org/pxlywz1ja9f6nczbjpzc6xbcj09zvj7a.narinfo': SSL peer certificate or SSH remote key was not OK (60); retrying in 255 ms
```
I found that curl from nixpkgs respond with error, when I call it to connect to cache.nixos.org:
```console
$ ~/.nix-profile/bin/curl -v -I -4 https://cache.nixos.org         
*   Trying 151.101.114.217:443...
* Connected to cache.nixos.org (151.101.114.217) port 443 (#0)
* ALPN: offers h2
* ALPN: offers http/1.1
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
* TLSv1.3 (IN), TLS handshake, Server hello (2):
* TLSv1.2 (IN), TLS handshake, Certificate (11):
* TLSv1.2 (OUT), TLS alert, unknown CA (560):
* SSL certificate problem: unable to get local issuer certificate
* Closing connection 0
curl: (60) SSL certificate problem: unable to get local issuer certificate
More details here: https://curl.se/docs/sslcerts.html

curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the web page mentioned above.
```
I tried to call curl with -k flag and it worked. Then I did export NIX_CURL_FLAGS=-k, but when I call nix-env it fails again with same error as above `SSL peer certificate or SSH remote key was not OK (60)`

Then I tried to deal with daemon as described below, but it didn't help.
```console 
$ sudo launchctl setenv NIX_CURL_FLAGS -k

$ sudo launchctl kickstart -k system/org.nixos.nix-daemon
```
### Notify maintainers
@lovek323

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixpkgs"`
 - channels(al.makarov): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183124
