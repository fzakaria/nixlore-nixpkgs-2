From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] wolfssl: add patches for CVE-2021-37155
Date: Mon, 09 Aug 2021 08:53:02 +0000
Message-ID: <133154.c895055131@nixpkgs.nixlore.dev>
In-Reply-To: <133154@nixpkgs.nixlore.dev>
References: <133154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133154#issuecomment-895055131
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Looks all good to me. For testing I recompiled curl against wolfssl using the following shell.nix on Fedora:
```nix
with import <nixpkgs> {};
let
  curlwolfssl = curl.override {
    sslSupport = false;
    wolfsslSupport = true;
  };
in
{
  my-env = stdenv.mkDerivation {
    name = "my-env";
    buildInputs = [
      curlwolfssl
    ];
  };
}
```
I tested the resulting curl binary and compared its output against my local curl binary provided by Fedora:
```bash
curl -2 https://nixos.org
curl --cacert /etc/ssl/certs/ca-bundle.crt https://nixos.org > 1.txt
/usr/bin/curl https://nixos.org > 2.txt
diff 1.txt 2.txt
```
The first line gives an error message "curl: (35) wolfSSL does not support SSLv2" confirming that wolfssl is indeed used. Diff of output of local curl and this new curl shows identical outputs as expected.

The ``--cacert`` flag ensures wolfssl finds the certificates.
