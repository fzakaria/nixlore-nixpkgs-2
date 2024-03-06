From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Wed, 06 Mar 2024 05:52:55 +0000
Message-ID: <171136.c1980135133@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-1980135133
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Aaand I have found even better solution, as the one above does not allow me to log-in into the account with fingerprinting sensor (but does allow to unlock). We need to write a proper configuration for `/etc/pam.d/gdm-fingerprint` case. So:
> > ```
> > security.pam.services.login.fprintAuth = false;
> > # similarly to how other distributions handle the fingerprinting login
> > security.pam.services.gdm-fingerprint = lib.mkIf (config.services.fprintd.enable) {
> >       text = ''
> >         auth       required                    pam_shells.so
> >         auth       requisite                   pam_nologin.so
> >         auth       requisite                   pam_faillock.so      preauth
> >         auth       required                    ${pkgs.fprintd}/lib/security/pam_fprintd.so
> >         auth       optional                    pam_permit.so
> >         auth       required                    pam_env.so
> >         auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so
> >         auth       optional                    ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so
> > 
> >         account    include                     login
> > 
> >         password   required                    pam_deny.so
> > 
> >         session    include                     login
> >         session    optional                    ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start
> >       '';
> >     };
> > };
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > Hopefully, that will help somebody.
> 
> This is awesome. Can you PR these code into nixpkgs?

@panda2134 / @arbv 
Is this still working for you? It was for me up until a few days ago.

Thank you. 

Is this still working for you? It was for me up until a few days ago.

Thank you.
