From: "egasimus" <egasimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shouldn't environment.homeBinInPath put ~/bin at the end of $PATH instead?
Date: Thu, 23 Jul 2020 22:02:28 +0000
Message-ID: <93723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93723
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of having a a system-sanctioned user-writable `bin` directory a lot, because it really lowers the barrier to entry for user scripting, and giving users somewhere to collect the entry points for their custom programs is good UX.

However, as it stands right now, I would definitely *not* toggle that feature on my system, and here's why:

https://github.com/NixOS/nixpkgs/blob/69af91469be26a8d28052f3d8de6d48c0b5e05bc/nixos/modules/config/shells-environment.nix#L198

Putting `~/bin` at the very beginning of the system `PATH` leaves the door open for a malicious script dropped in there to silently override any program - e.g. a fake `ls` wrapper can trivially `curl -X POST` a SSH private key, then delete itself, leaving no trace that the user has just been compromised without even having to elevate privileges. (Of course, how that script would end up there is a different part of the story.)

Sandboxing tools like Firejail or AppArmor are meant to mitigate exactly such scenarios - but those aren't enabled by default, either. So, should this setting be changed (or an alternative one added) to append `~/bin` to the end of the path instead (maybe also allow for a custom directory such as `~/Scripts` to be specified?) Any thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93723
