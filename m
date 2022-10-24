From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wordpress+nginx: enableACME does not work
Date: Mon, 24 Oct 2022 14:04:38 +0000
Message-ID: <197561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197561
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

wordpress and `enableACME` can not generate a certificate.  
This is caused by wordpress, which includes a "deny-all" that overrides the acme directory

### Steps To Reproduce
Steps to reproduce the behavior:
any wordpress + nginx with enableACME
```
nginx = {
  virtualHosts = {
    "example.com" = {
      enableACME = true;
      addSSL = true;
      http2 = true;
      listen = [
        { addr = "[0.0.0.0]"; port = 80; }
        { addr = "[0.0.0.0]"; port = 443; ssl=true; }
      ];
};};};
wordpress = {
  webserver = "nginx";
  sites = {
    "example.com" = {
       ...your conf...
};};};
```
nginx error will look like:
```
[error]: ... access forbidden by rule, client: [cut], server: example.com, request: "GET /.well-known/acme-challenge/blablabla HTTP/1.1", host: "example.com"
```
### Expected behavior
certificate is generated correctly and conf reloaded

### Additional context
the nginx generated conf that creates the problem is:
```
		location /.well-known/acme-challenge {
			root /var/lib/acme/acme-challenge;
			auth_basic off;
		}
                [cut]
		location ~ /\. {
			deny all;
		}
```

Due to nginx precendence rules, the `~` has precedence over the initial `location /.well-known...`, which is never triggered.

Current workaround: nested location in the location that overrides ACME
```
nginx.virtualHosts."example.com".locations = {
            "~ /\\." = {
              extraConfig = ''
                location ~ /\.well-known/acme-challenge {
                  root /var/lib/acme/acme-challenge;
                  allow all;
                }
              '';
            };};
```

Best resolution (IMHO, untested): change enableACME to generate a regex, like `location ~ /\.well-known/acme-challenge`

### Notify maintainers

Can't find maintainers, pinging the wp-nginx committer @eonpatapon and a few of the last committers in the module: @onny @pennae 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.2, NixOS, 22.05 (Quokka), 22.05.3705.44fc3cb0973`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197561
