From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Startx improvements
Date: Sat, 31 Oct 2020 20:38:20 +0000
Message-ID: <100774.c719985714@nixpkgs.nixlore.dev>
In-Reply-To: <100774@nixpkgs.nixlore.dev>
References: <100774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100774#issuecomment-719985714
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes it to the default upstream Xorg logfile location. The logfile was hard-coded by us to a non-standard location because of an issue someone had in 2012 which was likely caused by Nixpkgs patching the log location to be inside the Nix store, which I also fixed.

The upstream default log location for regular users is inside their home dir, /var/log will only be used when manually running X as root.

I really don't think we need a tmpfiles rule for this. Xorg logs are kilobytes and are rotated automatically AFAICT. They're aren't even going to be there in most cases as you need to *manually* run X as root.     

You probably don't even want them to be deleted automatically as you might want to audit them after a catastrophic failure.

If you `sudo startx` for some strange reason and care about a few kilobytes in /var/log, you should just delete them manually.
