From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd's nixos module by default returns policykit auth errors
Date: Fri, 30 Apr 2021 08:00:45 +0000
Message-ID: <121121.c829918309@nixpkgs.nixlore.dev>
In-Reply-To: <121121@nixpkgs.nixlore.dev>
References: <121121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121121#issuecomment-829918309
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my system, I don't need any changes in my config once I've modified pcscd.nix (in nixpkgs) to

    systemd.packages = [ pkgs.pcsclite ];

instead of

    systemd.packages = [ (getBin pkgs.pcsclite) ];

I still need to reboot to bee 100% sure, though.

I  don't really understand what this change implies, but notice that pcsclite polkit rules all have

    <allow_active>yes</allow_active>

which means that any active user (with an active session) can perform these actions unauthenticated. So we shouldn't need to define rules, as @euank did.
