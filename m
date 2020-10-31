From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: Explain how to link to options in the manual
Date: Sat, 31 Oct 2020 16:57:07 +0000
Message-ID: <102246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102246
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to write a release notes entry and spending an unjustified amount of time trying to make the hyperlink to a NixOS option documentation work.

I want to link to `systemd.services.<name>.unitConfig`.

Searching in the existing release notes code, I found repeated usage of at least the following patterns, out of which only one works:

* `<option>networking.interfaces.&lt;name&gt;.useDHCP = true;</option>`
  * **does not work**, no hyperlink is created
* `<varname>hardware.logitech.lcd.enable</varname>`
  * **does not work**, no hyperlink is created; probably `<varname>` wasn't made for this
* `<literal>security.acme.certs._name_.user</literal>`
  * **does not work** (as expected, given that it's `<literal>`, no hyperlink is created, and that's probably fine given that this is the _old_ value for the option), but it still renders wrong in the manual, namely as `security.acme.certs._name_.user`
* <literal>services.tinc.networks.&lt;name&gt;.bindToAddress</literal>
  * **does not work** (`<literal>` was used so no link is created)
* `<xref linkend="opt-systemd.network.networks._name_.dhcpV4Config"/>`
  * **works**

Thus, only few people seem to know how to link to a NixOS option, so the manual is full of non-working links.

## Proposed solution

* Why does `<option>` even exist if it doesn't link correctly? Is it for command line options? We need to explain it.
* Could we have a `<nixos-option>` tag that "just works" without escaping and magic prefixes e.g. `<nixos-option>systemd.services._name_.unitConfig</nixos-option>`?
* We should recommend one way to refer to no-longer-existing / removed options (probably `<literal>`).
* We should explain somewhere easy to find what the correct way is, and that `<option>`, `<varname>`, `<literal>` are all wrong for this purpose.
  This should probaly be done in [`contributing-to-this-manual.xml`](https://github.com/NixOS/nixpkgs/blob/a64f9cfab46dc824b119d1963d72b5b6a891b762/nixos/doc/manual/contributing-to-this-manual.xml).

---

CC a somwhat arbitrary list of contributers that might be interested/knowledgeable in this: @edolstra @jonringer @jtojnar @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102246
