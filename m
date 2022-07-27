From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl unable to establish ssl connections since update to 21.11
Date: Wed, 27 Jul 2022 21:58:45 +0000
Message-ID: <148686.c1197414025@nixpkgs.nixlore.dev>
In-Reply-To: <148686@nixpkgs.nixlore.dev>
References: <148686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148686#issuecomment-1197414025
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just mentioning that I saw this issue with curl as well, and the fix was @liketechnik 's solution, which I materialized declaratively with this config in configuration.nix:
```
  environment.variables = {
    # ...
    # fix for this curl issue with https requests: https://github.com/NixOS/nixpkgs/issues/148686
    CURL_CA_BUNDLE = "/etc/pki/tls/certs/ca-bundle.crt"; # this is the value of $SSL_CERT_FILE ; may be brittle
  };
```
I will next try to add `cacert` to my `systemPackages` and remove this extra env config to see if that fixes it without the brittleness
