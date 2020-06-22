From: "cebaa" <cebaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Mon, 22 Jun 2020 03:18:46 +0000
Message-ID: <89806.c647247459@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-647247459
X-GitHub-Login: cebaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, that means that there's now window asking for your credentials?

Yeah. The error comes after the credentials are inputted. If I kill it after it starts spinning and re-run, it will not ask for credentials again since it caches them, but will still print the error and enter the spinning state.

> Did Citrix ask to accept the EULA on the startup (should happen whenver ~/.ICAClient is removed)?

Yes.

> Which desktop env are you on?

Xfce.

> While you're at it, you could try to check with WireShark whether there's some citrix-related traffic and check dmesg and journald for suspicious things.

Nothing in either `dmesg` or `journalctl -l` is output after starting `selfservice`.

With `wireshark`, I can see DNS and HTTP requests every now and then towards the addresses in Beacons in `~/.ICAClient/config/ServiceRecord.xml`. Nothing popped out as suspicious.

When completely disabling the wired interface (`ip link set enp5s0 down`), I get the error:

```
Error in connection:
The server hostname could not be resolved.
```

but I still get the Glib error in console and GUI hangs spinning.

> Btw, just in case, do you need some special certs to access the netscaler gateway in the browser?

No.

I have a xubuntu installation where citrix is working fine. It's on the same box where I'm troubleshooting this. I'll try to see if there's something different there and report back. Perhaps the error is a red-herring and something else is going on.
