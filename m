From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: https://search.nixos.org/options show strange example for httpd .listen ? (json? python?)
Date: Thu, 07 Oct 2021 01:20:20 +0000
Message-ID: <140822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140822
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

on 

https://search.nixos.org/options?channel=21.05&show=services.httpd.virtualHosts.%3Cname%3E.listen&from=0&size=50&sort=relevance&type=packages&query=services.httpd.virtualHosts.%3Cname%3E.listen

code given in the example section is 


`[
  {
    "ip": "195.154.1.1",
    "port": 443,
    "ssl": true
  },
  {
    "ip": "192.154.1.1",
    "port": 80
  },
  {
    "ip": "*",
    "port": 8080
  }
]
`

is that even valid nix notation, of have i drank too much coffee?

`
          services.httpd.enable = true;
          services.httpd.virtualHosts.localhost = {
            listen = [{ ip = "*"; port = 9000; }];
            adminAddr = "foo@example.org";
            documentRoot = "/tmp";
          };
`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140822
