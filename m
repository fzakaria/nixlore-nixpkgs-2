From: "fluffynukeit" <fluffynukeit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock pam authentication is broken on non-NixOS; pam.d file isn't respected
Date: Fri, 01 Apr 2022 16:19:03 +0000
Message-ID: <128523.c1086106614@nixpkgs.nixlore.dev>
In-Reply-To: <128523@nixpkgs.nixlore.dev>
References: <128523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128523#issuecomment-1086106614
X-GitHub-Login: fluffynukeit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have more information about this issue.  In my case, I was running on Ubuntu, and Ubuntu and other Debian variants maintain a version of PAM that supports the @include directive in /etc/pam.d configuration files.  The nixpkgs PAM version does not support this, so when nixpkgs pamtester tried to access the systems /etc/pam.d/other file, it could not read the file because it included @include lines.  

I tried temporarily changing the /etc/pam.d/other configuration file to not use @include and instead copied the content of the included files directly to the other file.  This got past the original problem, but then pam had problems finding multiple pam modules required by my system's setup.  I was unable to find whether these modules were in nixpkgs and what derivations I'd need to use them.  Instead, I gave up on using nix for my jupyterhub deployment and instead just installed from debian.  I still use nix for the single user services that jupyterhub launches after login is validated, though.

If you have a problem with PAM, you can check the systemd journal for previous PAM errors using `journalctl -r | grep PAM` or just using `journalctl -f` and looking manually for new errors as they show up.  I have found them to be quite informative in contrast to the command line Permission Denied error.
