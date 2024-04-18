From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Google Authenticator TOTP for sshd
Date: Thu, 18 Apr 2024 22:06:58 +0000
Message-ID: <115044.c2065409087@nixpkgs.nixlore.dev>
In-Reply-To: <115044@nixpkgs.nixlore.dev>
References: <115044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115044#issuecomment-2065409087
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still a valid issue.  If you want to enable Google Authenticator without passwords (i.e. ssh key + 2FA) it seems that you have to format the whole config file as text. For example this seems to mostly work:

```nix
    security.pam.services = {
      sshd.text = ''
        account required pam_unix.so # unix (order 10900)

        auth required ${pkgs.google-authenticator}/lib/security/pam_google_authenticator.so nullok no_increment_hotp # google_authenticator (order 12500)
        auth sufficient pam_permit.so

        session required pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
        session required pam_unix.so # unix (order 10200)
        session required pam_loginuid.so # loginuid (order 10300)
        session optional ${pkgs.systemd}/lib/security/pam_systemd.so # systemd (order 12000)
      '';
    };
```

You also need some settings on the OpenSSH module:

```nix
    services.openssh = {
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = true;
        AuthenticationMethods = "publickey,keyboard-interactive";
        PermitRootLogin = "yes"; # disable "prohibit-password", which breaks PAM
      };
    };
```
