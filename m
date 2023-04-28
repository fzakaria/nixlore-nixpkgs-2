From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Fri, 28 Apr 2023 12:42:55 +0000
Message-ID: <227401.c1527507997@nixpkgs.nixlore.dev>
In-Reply-To: <227401@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#issuecomment-1527507997
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the assertion to the following format:
```
    assertions = [{
      assertion = (cfg.tls.loader == "file") -> (
        cfg.tls.certificates != null &&
        length cfg.tls.certificates > 0 &&
        all (attrs: attrs ? certPath && attrs ? keyPath) cfg.tls.certificates
      );
      message = ''
        If maddy is configured to use TLS, tls.certificates with attribute
        pairs of certPath and keyPath must be provided.
        Read more about obtaining TLS certificates here:
        https://maddy.email/tutorials/setting-up/#tls-certificates
      '';
    }];
```
It does check if entries are present in the `certificates` list but unfortunately the last check if both keys are present in the attribute set doesn't seem to work, it still tries to evaluate and fails:
```
error: A definition for option `services.maddy.tls.certificates."[definition 1-entry 2]".certPath' is not of type `path'. Definition values:
       - In `/home/onny/projects/nixpkgs/nixos/modules/services/mail/maddy.nix': null
(use '--show-trace' to show detailed location information)
```
