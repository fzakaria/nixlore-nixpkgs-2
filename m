From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl unable to establish ssl connections since update to 21.11
Date: Sun, 05 Dec 2021 09:51:26 +0000
Message-ID: <148686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148686
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
curl is unable to establish SSL connections and exits with `curl: (60) SSL certificate problem: unable to get local issuer certificate`, though that can be circumvented (see reproduction).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to connect to an https url with curl:
```sh
$ curl https://curl.se/download/curl-7.80.0.tar.gz
curl: (60) SSL certificate problem: unable to get local issuer certificate
More details here: https://curl.se/docs/sslcerts.html

curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the web page mentioned above.
```
2. The error can be circumvented using nix's `SSL_CERT_FILE` env variable and curl's ability to read the env variable `CURL_CA_BUNDLE` (cf. https://curl.se/docs/sslcerts.html):
```sh
$ CURL_CA_BUNDLE=$SSL_CERT_FILE curl https://curl.se/download/curl-7.80.0.tar.gz --output /dev/null
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 4069k  100 4069k    0     0   959k      0  0:00:04  0:00:04 --:--:--  959k
```
### Expected behavior
curl successfully establishes ssl connection without having to specify any variables or options.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Looking at the git history of curl, 4e1b102af618fc3e8da11da8a0cea28e5c104f3a might be relevant, though I don't have any idea if it really is (e. g. I don't know anything about building/packaging curl and/or ssl stuff on nix).

Not sure if relevant, but my system is using nix flakes.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev
copying path '/nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2-xanmod1-tt, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148686
