From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The globalRedirect and enableACME options under services.nginx.virtualHosts produce a broken nginx config when used together
Date: Thu, 04 Feb 2021 16:12:16 +0000
Message-ID: <111939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111939
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `globalRedirect` option undermines the `enableACME` option by forcing all requests to be redirected, including those made to `.well-known/acme-challenge`

**To Reproduce**

Use the following nginx configuration:

```nix
{
  security.acme.acceptTerms = true;
  security.acme.email = "YOUR_EMAIL_ADDRESS";
  networking.firewall.allowedTCPPorts = [ 80 443 ];
  services.nginx.enable = true;
  services.nginx.virtualHosts.redirector = {
    addSSL = true;
    enableACME = true;
    serverName = "example.com";
    globalRedirect = "www.example.com";
  };
}
```

**Expected behavior**
A certificate is obtained successfully, and all requests are redirected to www.example.com

**Actual behavior**
The certificate request script fails because the ACME challenge is redirected to www.example.com

This happens because the resulting `return 301 http://www.example.com$request_uri;` directive is placed on the root of the `server {}` directive, instead of being nested in a new `location / {}` directive.

**Notify maintainers**
@globin @arianvp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111939
