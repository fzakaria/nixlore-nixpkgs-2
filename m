From: "cebaa" <cebaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Sun, 21 Jun 2020 21:18:13 +0000
Message-ID: <89806.c647182931@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-647182931
X-GitHub-Login: cebaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was there any output from the tool?

Whenever I start it (without `gdb`), I just get this:

```
(.selfservice-wrapped:16314): GLib-CRITICAL **: 16:11:17.634: g_variant_new_string: assertion 'g_utf8_validate (string, -1, NULL)' failed
```

The GUI is displayed, but it just displays "Citrix Receiver" and the spinner that spins forever after printing that in the console.

> Have you tried e.g. removing ~/.ICAClient temporarily?

Removing it did not help.

> And, from which dir

Tried from these:

```
/
/tmp
/home/cebaa
/nix/store/pnf3ympk8ypfvz992hjpxvjfyzpbbsgw-citrix-workspace-20.04.0.21/bin
/nix/store/pnf3ympk8ypfvz992hjpxvjfyzpbbsgw-citrix-workspace-20.04.0.21/opt/citrix-icaclient
```

Same outcome.

> and as which user did you run it?

Using my normal user (`users.users.cebaa` in `/etc/nixos/configuration.nix`).

Looking at the `gdb` stacktrace, it looks like it's failing while trying to launch a WebKit browser. Not sure if there's anything else that WebKit requires on top of everything else.
