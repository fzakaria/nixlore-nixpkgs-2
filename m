From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Thu, 04 Apr 2024 14:38:54 +0000
Message-ID: <171136.c2037399014@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-2037399014
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hopefully, that will help somebody
> 
> Yes, that is a _huge_ improvement for me on GDM on a Framework 13. Even though this is getting out of scope of the original issue, I'll mention what your PAM configuration fixes for me in case others end up here with the same problems.
> 
> Prior to using the PAM configuration above, I was seeing these issues:
> 
>     * no feedback from fingerprint reader until a successful match happens and login starts
> 
>     * I would _always_ get a failed fingerprint message on the gnome login screen before I could login successfully
> 
>     * Once I got a successful fingerprint reading, it would take ~20s to login. I think this behavior started with NixOS 23.05 but I never figured out what caused it.
> 
>     * The following messages in the logs `journalctl _UID=1000`
> 
> 
> ```
> .gnome-shell-wr[3080]: Fingerprint service failed almost immediately, considering it unavailable.
> .gnome-shell-wr[3080]: Please fix your configuration by running: authselect select --force sssd with-fingerprint with-silent-lastlog
> ```
> 
> With the PAM configuration @arbv posted, I get appropriate text prompts in GDM and the message "Failed to match fingerprint" shakes back-and-forth immediately if it fails to match. And if it does match, then login is immediate.

Exactly same issue here :3
Someone should continue #282322 work.
