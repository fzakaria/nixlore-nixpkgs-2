From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 31 Jul 2021 12:59:44 +0000
Message-ID: <130380.c890344969@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-890344969
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to compile `switchboard-plug-onlineaccounts` [6.1.0](https://github.com/elementary/switchboard-plug-onlineaccounts/tree/0243c519e3576b49d50ade6394356b9aa2ae9b68), probably need some help with this.

- [build log](https://gist.github.com/bobby285271/8cc47f943f251a1353bcbde69c10411a)
- [related upstream code - `src/Dialogs/Imap/ImapDialog.vala` #L431-L435](https://github.com/elementary/switchboard-plug-onlineaccounts/blob/0243c519e3576b49d50ade6394356b9aa2ae9b68/src/Dialogs/Imap/ImapDialog.vala#L431-L435)

I have checked [valadoc](https://valadoc.org/camel-1.2/Camel.Service.html) and cannot find anything about `Camel.Service.error_quark ()`.
6.1.0 was released 2 days ago and hasn't entered [elementary Daily](http://ppa.launchpad.net/elementary-os/daily/ubuntu/pool/main/s/switchboard-plug-onlineaccounts/) yet but I think [it builds upstream](https://github.com/elementary/switchboard-plug-onlineaccounts/runs/3184835284).

Update: Just found similar code from the elementary/mail repository [`src/Backend/Session.vala` #L106-L113](https://github.com/elementary/mail/blob/4704152b9838cf0b9b1984a4454338d2a7ea2531/src/Backend/Session.vala#L106-L113), as `elementary-mail` builds I guess I am missing something.

Update 2: I am copying the solution from elementary/mail, maybe I will need to learn something about vala first...
See dc3aa27856c98f121073f761fac210514f67fc91 for my workaround.

Update 3: Seems that the compilation issue of `switchboard-plug-onlineaccounts` can be reproduced on Arch Linux.
https://alucryd.xyz/#/builders/353/builds/10
Reported to upstream: https://github.com/elementary/switchboard-plug-onlineaccounts/issues/198
