From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apache module can't do ip-based VirtualHosts
Date: Sat, 20 Aug 2022 21:56:23 +0000
Message-ID: <187645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187645
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This commit https://github.com/NixOS/nixpkgs/commit/79215f0df1ddf4bf0db7dc4c5789f8dae9f9bb02#diff-c4e76be6d8d687a02103da358697dd78a98738f3a1bc20c52b3a00fbccf2e6a9R262

Changes apache-httpd/default.nix so that it generates ``Listen`` directives from all the virtualHosts.

This makes it impossible to have two services.httpd.virtualHosts with different IP addresses and the same port, eg:

<VirtualHost 127.0.0.1:80>...``

and

``<VirtualHost *:80>...``

With virtual hosts like this you'd need this Listen directive:

``Listen *:80``

But the apache nix module generates:
```
Listen 127.0.0.1:80
Listen *:80
```
This is an invalid configuration, and Apache will refuse to start, because it's not possible to listen on both of these at once. You get errors like:

``(98)Address already in use: AH00072: make_sock: could not bind to address 0.0.0.0:80``

### Steps To Reproduce
Steps to reproduce the behavior:

Something like this:
```
services.httpd.virtualHosts = {
    "1localhost" = {
        listen = [
            {ip = "127.0.0.1"; port = 80; ssl = false;}
            {ip = "[::1]"; port = 80; ssl = false;}
        ];
        addSSL = false;
        extraConfig = "VirtualDocumentRoot /var/www/private/%-2+"
    }:
    "2public" = {
        # no listen directive
        addSsl = false;
        extraConfig = "VirtualDocumentRoot /var/www/public/%0"
    };
};
```
### Expected behavior
It should be possible to do ip/port virutalhosts

Possible solutions:
1. The code to generate ``Listen`` directives is improved
2. There is a way to specify the ``Listen`` directives for cases like this where the auto-generated ones don't work.

### Notify maintainers
I don't understand how to look up meta.maintainers. Please add a shell one-liner to the instructions here like you do for Metadata below.

I think @aanderse commited the change that broke this use case.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(jasonwoof): `"nixos-21.11pre317242.bc9b956714e, nixpkgs-21.11pre317548.e0ce3c683ae"`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/home/jasonwoof/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187645
