From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phosh: PIN unlock issue
Date: Tue, 18 May 2021 03:37:19 +0000
Message-ID: <123435.c842800465@nixpkgs.nixlore.dev>
In-Reply-To: <123435@nixpkgs.nixlore.dev>
References: <123435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123435#issuecomment-842800465
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, that pam file is not testing for anything meaningful, so it shouldn't come as a surprise. Login works if you are not root.

- pam_nologin is a PAM module that prevents users from logging into the system when /etc/nologin exists
- pam_succeed_if.so is designed to succeed or fail authentication based on characteristics of the account belonging to the user being authenticated.
- pam_securetty is a PAM module that allows root logins only if the user is logging in on a "secure" tty,

(Quoting from their individual manpages)

> When using the manjaro bit verbatim, you just can't unlock!

Because we have no `system-local-login` pam.d file.
