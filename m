From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check nixos-container names for underscores
Date: Tue, 19 Mar 2024 22:44:32 +0000
Message-ID: <224666.c2008288913@nixpkgs.nixlore.dev>
In-Reply-To: <224666@nixpkgs.nixlore.dev>
References: <224666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224666#issuecomment-2008288913
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grindhold Sorry for missing this!

I had a look for systemd's docs on name validiity, and found that underscores are (or can be?) escaped with `systemd-escape`: https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#String%20Escaping%20for%20Inclusion%20in%20Unit%20Names .

Is it better to just escape names, rather than prohibit names with underscores? Alternatively, if we did want to prohibit names, would it be better to prohibit underscores for all systemd names, not just those in nixos/modules/virtualisation/nixos-containers.nix ?

I see there's a few places in nixpkgs where we already use systemd-escape.
