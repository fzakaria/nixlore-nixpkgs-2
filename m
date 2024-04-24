From: "tasiaiso" <tasiaiso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Google Authenticator TOTP for sshd
Date: Wed, 24 Apr 2024 13:33:04 +0000
Message-ID: <115044.c2074962704@nixpkgs.nixlore.dev>
In-Reply-To: <115044@nixpkgs.nixlore.dev>
References: <115044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115044#issuecomment-2074962704
X-GitHub-Login: tasiaiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pdg137 This works for me as well [in my config](https://gitea.com/tasiaiso/nixos-config/src/branch/master/common/services/sshd.nix), thanks !

For the other people that comes across this thread, this is what I believe this does:

```nix
# Check for the client's public key
account required pam_unix.so # unix (order 10900)

# Actually check for the 2FA code.
# "nullok": accept session if .google_authenticator doesn't exist
# "no_increment_hotp": make sure the counter isn't incremented for failed attempts.
auth required ${pkgs.google-authenticator}/lib/security/pam_google_authenticator.so nullok no_increment_hotp # google_authenticator (order 12500)
# If .google_authenticator isn't present, you can still let them through
auth sufficient pam_permit.so

# Load the environment variables for the new ssh session
session required pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
# Logs when a user logins or leave the system. 
session required pam_unix.so # unix (order 10200)
# Record user's login uid to the process attribute 
session required pam_loginuid.so # loginuid (order 10300)
# Register user sessions in the systemd login manager
session optional ${pkgs.systemd}/lib/security/pam_systemd.so # systemd (order 12000)
```

Let me know if I got anything wrong.
