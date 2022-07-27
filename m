From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging historical interfaces for opensmtpd
Date: Wed, 27 Jul 2022 11:20:25 +0000
Message-ID: <183092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183092
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Howdy @obadz and @ekleog (whom are the [current maintainers](https://github.com/NixOS/nixpkgs/blob/1c99518c6f804c0d23ff82a20904768f18512909/pkgs/servers/mail/opensmtpd/default.nix#L62) of opensmtpd). I've opened this issue to start a discussion about the approach to packaging/making available the historical interfaces. 

The following is from the opensmtpd README.md

```
## Setup historical interface

OpenSMTPD provides a single utility `smtpctl` to control the daemon and
the local submission subsystem.

To accomodate systems that require historical interfaces such as `sendmail`,
`newaliases` or `makemap`, the `smtpctl` utility can operate in compatibility
mode if called with the historical name.

On mailwrapper-enabled systems, this is achieved by editing `/etc/mailer.conf`
and adding the following lines:

    sendmail        /usr/sbin/smtpctl
    send-mail       /usr/sbin/smtpctl
    mailq           /usr/sbin/smtpctl
    makemap         /usr/sbin/smtpctl
    newaliases      /usr/sbin/smtpctl


Whereas on systems that don't provide mailwrapper, it can be achieved by
setting the appropriate symbolic links:

    ln -s /usr/sbin/smtpctl sendmail
    ln -s /usr/sbin/smtpctl send-mail
    ln -s /usr/sbin/smtpctl mailq
    ln -s /usr/sbin/smtpctl makemap
    ln -s /usr/sbin/smtpctl newaliases


The OpenSMTPD project leaves it up to the package maintainers to setup the
links in their packages as it is very hard for us to accomodate all systems
with the prefered method in a clean way.
```

Thoughts: Installing opensmtpd should also create these symlinks (but nixified of course)

```
    ln -s /usr/sbin/smtpctl sendmail
    ln -s /usr/sbin/smtpctl send-mail
    ln -s /usr/sbin/smtpctl mailq
    ln -s /usr/sbin/smtpctl makemap
    ln -s /usr/sbin/smtpctl newaliases
```

Thus a user can do

```
$ sendmail
$ send-mail
$ mailq
$ makemap
$ newaliases
```

 Why? `makemap` is required to generate tables. Without `makemap` one cannot properly configure opensmtpd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183092
