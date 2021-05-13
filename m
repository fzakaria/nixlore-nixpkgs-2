From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [20.09] prosody: 0.11.6 -> 0.11.9
Date: Thu, 13 May 2021 17:58:19 +0000
Message-ID: <122871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122871
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

The prosody project has issues a new [release] and published security
[advisory] for CVE-2021-32918, CVE-2021-32920, CVE-2021-32921,
CVE-2021-32917 and CVE-2021-32919.

This (backport) also includes security fixes for:
 * mod_websocket: Enforce size limits on received frames (no CVE number)
 * mod_saslauth: Disable ‘tls-unique’ channel binding with TLS 1.3 (no CVE number)

among other fixes from the [0.11.7] & [0.11.8] releases.

[advisory]: https://prosody.im/security/advisory_20210512/
[release]: https://blog.prosody.im/prosody-0.11.9-released/
[0.11.7]: https://blog.prosody.im/prosody-0.11.7-released/
[0.11.8]: https://blog.prosody.im/prosody-0.11.8-released/

This is a backport of #122868 with some minor changes to make tests pass again and to make error output (of failing tests) more readable.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122871
base-commit: c85e2a478c26cfd77d1445169e51475afe9cc7cd
