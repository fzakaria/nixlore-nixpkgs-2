From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM service configuration blocks `login` for AD users
Date: Wed, 18 May 2022 10:03:20 +0000
Message-ID: <128116.c1129817313@nixpkgs.nixlore.dev>
In-Reply-To: <128116@nixpkgs.nixlore.dev>
References: <128116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128116#issuecomment-1129817313
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for sssd, it looks like gnome keyring would be propagated correctly ([sssd 2.2.2 release notes](https://sssd.io/release-notes/sssd-2.2.2.html)). So probably the comment

>  Modules in this block require having the password set in PAM_AUTHTOK.
    pam_unix is marked as 'sufficient' on NixOS which means nothing will run
    after it succeeds. Certain modules need to run after pam_unix
    prompts the user for password so we run it once with 'required' at an
    earlier point and it will run again with 'sufficient' further down.
    We use try_first_pass the second time to avoid prompting password twice
    
from https://github.com/NixOS/nixpkgs/blob/d1aa855491b03eeb91a474deb43df89a7c03f484/nixos/modules/security/pam.nix#L413 is likely not true anymore for sssd
