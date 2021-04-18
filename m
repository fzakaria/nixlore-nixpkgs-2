From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ssh) authentication fails for root with empty password on netboot image
Date: Sun, 18 Apr 2021 16:45:35 +0000
Message-ID: <119710.c822021701@nixpkgs.nixlore.dev>
In-Reply-To: <119710@nixpkgs.nixlore.dev>
References: <119710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119710#issuecomment-822021701
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some misc. notes:

So, I still don't know about how to make this more debuggable, but at least with respect to authentication on su and sshd with PAM, it should be observed that only the `password` lines have `nullok` set by default, not the `auth` lines, which are responsible for determining how the password is checked. ( https://github.com/NixOS/nixpkgs/blob/5a333c5f091b88007caf1041bbb651867a449c5a/nixos/modules/security/pam.nix#L447 )

`nullok` can be added to the auth section with `security.pam.services.<name>.allowNullPassword = true;`

This seems to exist since https://github.com/NixOS/nixpkgs/commit/5dfaf565bf4f257121df6c4c19b590bee935605d , and is enabled for a few services https://github.com/NixOS/nixpkgs/search?q=allownullpassword

- [ ] by what criteria is it enabled or not?
- [ ] What does `Note that regardless of what the pam_unix2 documentation says, accounts with hashed empty passwords are always allowed to log in.` mean?

Some orientational docs can be read at http://www.linux-pam.org/Linux-PAM-html/sag-configuration-file.html .
- [ ] however it seems it hasn't been updated since 2010 (this may just be the date not being updated - the source still seems to say 2010) as opposed to https://github.com/linux-pam/linux-pam/tree/master/doc

sshd can partly be debugged by passing `-d` or setting `LogLevel DEBUG3` or such (per the man page), though that didn't help in the PAM case since sshd probably doesn't handle any of that. In the case of prepending `UsePAM no` to sshd_config, the debug output still didn't seem to help.

Here is an example of a pam file for su:
```# Account management.
account required pam_unix.so






# Authentication management.

auth sufficient pam_rootok.so

auth required pam_faillock.so







auth sufficient pam_unix.so   likeauth try_first_pass




auth required pam_deny.so

# Password management.
password sufficient pam_unix.so nullok sha512







# Session management.
session required pam_env.so conffile=/nix/store/l0pbij6sknb3a14cwwlpqxp2hwhhz1js-pam-environment readenv=0

session required pam_unix.so
```
Asking the person that helped me notice the nullok issue about debugging pam, they said:
```
The last few times I've had to deal with pam configs, I went for a mix of staring at the configs real hard, adding debug flags to modules which support it, and sprinkling pam_debug invocations all over the place?
```
- [ ] https://www.ibm.com/docs/en/aix/7.2?topic=modules-enabling-pam-debug mentions something about /etc/pam_debug but is probably AIX only?
