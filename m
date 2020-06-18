From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gauche: $NIX_SSL_CERT_FILE is passed as is
Date: Thu, 18 Jun 2020 04:05:45 +0000
Message-ID: <90707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90707
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

It should be the path to ca-bundle.crt.

**To Reproduce**
```
$ nix-shell -p gauche --run gosh
gosh> (begin (use rfc.http) (http-get "duck.com" "/?q=gauche")) 
file '$NIX_SSL_CERT_FILE' does not exist
*** ERROR: TLS handshake failed: -514
Stack Trace:
_______________________________________
  0  (tls-connect tls (connect-socket))
        at "/nix/store/z1a9p4m3r7da0xb0hx2l6x69rm787cfn-gauche-0.9.9/share/gauche-0.97/0.9.9/lib/rfc/http.scm":749
  1  (start-connection conn)
        at "/nix/store/z1a9p4m3r7da0xb0hx2l6x69rm787cfn-gauche-0.9.9/share/gauche-0.97/0.9.9/lib/rfc/http.scm":758
  2  (with-connection conn (^ (i o) (request-response i o method u ...
        at "/nix/store/z1a9p4m3r7da0xb0hx2l6x69rm787cfn-gauche-0.9.9/share/gauche-0.97/0.9.9/lib/rfc/http.scm":305
  3  (eval expr env)
        at "/nix/store/z1a9p4m3r7da0xb0hx2l6x69rm787cfn-gauche-0.9.9/share/gauche-0.97/0.9.9/lib/gauche/interactive.scm":269
gosh> 
```

**Expected behavior**
No error happens.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.2, NixOS, 20.09pre229870.22c98819ccd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre229870.22c98819ccd"`
 - channels(mnacamura): `"nixpkgs-20.09pre229671.9d0c3ffe678"`
 - nixpkgs: `/home/mnacamura/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90707
