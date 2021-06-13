From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add extraPackages option
Date: Sun, 13 Jun 2021 16:47:25 +0000
Message-ID: <126759.c860239852@nixpkgs.nixlore.dev>
In-Reply-To: <126759@nixpkgs.nixlore.dev>
References: <126759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126759#issuecomment-860239852
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of the options listed on that page, most are either part of desktop environments / window managers, or used to enable optional functionality / plugins by amending the `PATH` for executables, not user-provided scripts.
My analysis is that the only actual precedents appear to be the `firewall` module, the `incron` module, and the `zabbix{Agent,Proxy,Server}` modules.
The damage I see is that a larger number of configuration options requires more mental effort from people to configure a module - in this case from those not familiar with an extraPackages pattern. A disadvantage of offering multiple ways to achieve the same thing, but only in some cases (which this inevitably does), is that it only defers the hurdle to when the other way isn't available. By your argument, we should probably be adding thousands of options (a guesstimate) all over nixpkgs for extending the `PATH`.

If there was no cost to adding options I really wouldn't mind this, but I would strongly argue that there is, even beyond just evaluation time.
