From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openssh: add support for authorized principals
Date: Wed, 31 Jan 2024 22:18:43 +0000
Message-ID: <259425.c1920073630@nixpkgs.nixlore.dev>
In-Reply-To: <259425@nixpkgs.nixlore.dev>
References: <259425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259425#issuecomment-1920073630
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this from my linked issue, would be enough to get people started:

```nix
    options.openssh.authorizedPrincipals = mkOption {
      type = with types; listOf types.singleLineStr;
      default = [];
      description = mdDoc ''
        A list of authorized principals that may login as this user.

        By signing any ssh public key and including one of the principal's names
        listed in this option in the signature, the signing authority can authorize 
        the key holder to login as that user. Eliminated the need to change anything
        on the sshd host, when a new key holder need access. Solely the signing
        certificate needs to be configured on the host once, e.g. using 
        `services.openssh.extraConfig = "TrustedUserCAKeys ''${path_to_signing_certificate}";`.

        See: [SSH Certificate Authentication](https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/6/html/deployment_guide/sec-using_openssh_certificate_authentication)
      '';
      example = [
        "example@host"
        "foo@bar"
        "admins"
      ];
    };
```
Would you agree? No idea how to cross reference `services.openssh.extraConfig` in the docs though.
