From: "Kynson" <Kynson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Google Authenticator TOTP for sshd
Date: Tue, 27 Jan 2026 14:29:36 +0000
Message-ID: <115044.c3805542540@nixpkgs.nixlore.dev>
In-Reply-To: <115044@nixpkgs.nixlore.dev>
References: <115044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115044#issuecomment-3805542540
X-GitHub-Login: Kynson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this issue recently. Judging from the logic in pam.nix, maybe the following can serve as another potential patch without also enabling a password prompt (but a direct option in `service.openssh` might be better)

Add this block as an element of the list [here](https://github.com/NixOS/nixpkgs/blob/ff8aa693ba368484135f76db7e119f79419e8065/nixos/modules/security/pam.nix#L981). Attributes except `enable` might be extracted to a separate attr set to avoid repetition.

```nix
# More auth blocks above...
{
  name = "google_authenticator";
  # This is a standalone googleAuthenticator without depending on unixAuth
  enable = !cfg.unixAuth && cfg.googleAuthenticator.enable;
  control = "required";
  modulePath = "${pkgs.google-authenticator}/lib/security/pam_google_authenticator.so";
  settings = {
    no_increment_hotp = true;
    forward_pass = cfg.googleAuthenticator.forwardPass;
    nullok = cfg.googleAuthenticator.allowNullOTP;
  };
}
# auth blocks that requires unixAuth below...
```

This should allow google authenticator to exist on its own (if I understand this correctly, hopefully) and is in the correct order if `unixAuth` is true, in this case the old one will be used.

TBH, I am not familiar with PAM and nix so this might be a dumb idea. Therefore, someone with better knowledge is better suit for creating a PR.
