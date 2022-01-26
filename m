From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Wed, 26 Jan 2022 22:50:27 +0000
Message-ID: <156858.c1022674910@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1022674910
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so regarding systemd: From a quick peek into the source-code it luckily seems to be optional :)

```
README:        polkit (optional)

NEWS:        * Various systemd components will now bypass polkit checks for
NEWS:          root and otherwise handle properly if polkit is not found to
NEWS:          be around. This should fix most issues for polkit-less
NEWS-          systems. Quite frankly this should have been this way since
NEWS-          day one. It is absolutely our intention to make systemd work
NEWS:          fine on polkit-less systems, and we consider it a bug if
NEWS:          something does not work as it should if polkit is not around.
```

We might be able to avoid these issues by building systemd without polkit support:
```
meson_options.txt:option('polkit', type : 'combo', choices : ['auto', 'true', 'false'],
meson_options.txt:       description : 'polkit support')
```

A few relevant excepts from the release notes to figure out which components/features might be impacted:
```
NEWS-        * systemd-logind will now validate access to the operation of changing
NEWS:          the virtual terminal via a polkit action. By default, only users
NEWS-          with at least one session on a local VT are granted permission.

NEWS:        * When systemd requests a polkit decision when managing units it
NEWS-          will now add additional fields to the request, including unit
NEWS:          name and desired operation. This enables more powerful polkit
NEWS-          policies, that make decisions depending on these parameters.

NEWS-        * systemd-machined, systemd-logind, systemd: most bus calls are
NEWS:          now accessible to unprivileged processes via polkit. Also,
NEWS-          systemd-logind will now allow users to kill their own sessions
NEWS-          without further privileges or authorization.

NEWS:        * A number of bus APIs of PID 1 now optionally consult polkit to
NEWS-          permit access for otherwise unprivileged clients under certain
NEWS-          conditions. Note that this currently doesn't support
NEWS-          interactive authentication yet, but this is expected to be
NEWS-          added eventually, too.
```

There are also things like https://github.com/systemd/systemd/blob/5efbd0bf897a990ebe43d7dc69141d87c404ac9a/src/network/systemd-networkd.rules (a complete grep through the source-code might be a good idea).
