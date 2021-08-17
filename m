From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Tue, 17 Aug 2021 16:04:36 +0000
Message-ID: <100419.c900427419@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-900427419
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that "smtpq" is a user and a group meant to be created by the opensmtpd module. It seems to me that this user/group (and not the default _smtpq) is coded into the source code of the makemap feature, due to [the corresponding configuration flags](https://github.com/OpenSMTPD/OpenSMTPD/#add-opensmtpd-users) of the derivation.

To get smtpq, one can enable the openstmpd module like this
```
services.opensmtpd = {
  enable = true;
  serverConfiguration = ''
    listen on lo
    action "noop" relay
    match for any action "noop"
  '';
};
```
(NB: It seems that opensmtpd needs at least one action for the configuration file to validate... Let's say this is a kind of noop configuration, for dev purpose. To avoid any conflict with real emails, we listen on `lo` (and not the wifi) while developing this.)

Once the module is enabled, installing the opensmtpd package and executing makemap returns now

```
makemap: this program must be setgid smtpq
```

Adding `chown smtpq:smtpq $out/sbin/makemap` in the postInstall hook and reinstalling/re-executing returns

```
chown: invalid user: 'smtpq:smtpq'
```

Same kind of errors with `chown smtpq` or `chgr smtpq`. That might be due to how the user and group are set into the nix store but I'm not sure.
