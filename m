From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd Out-Of-Memory Killer
Date: Sat, 29 Nov 2025 09:49:20 +0000
Message-ID: <113903.c3591516934@nixpkgs.nixlore.dev>
In-Reply-To: <113903@nixpkgs.nixlore.dev>
References: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903#issuecomment-3591516934
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that oomd is not yet ready for desktop systems. In my experience earlyoom is by far more reliable than oomd, oomd kill even my DE process.

your DE needs to start sub-slices for each app (at least ones that are susceptible to hog memory), otherwise the whole DE gets killed, yes...

But what I don't get is, systemd-oomd itself is on by default, but no service or slice gets ManagedOOM* setting set at all unless you set systemd.oomd.enableRootSlice (or enableSystemSlice or enableUserSlices), so this service is perfectly useless in its default settings?
I understand not enabling UserSlices (and thus not the root slice either) by default because of the above DE problem, but shouldn't enabling system slice be done by default?...

Well, at least now I know what I need to enable to stop hanging my system on large nix build :| (system slice is enough because builder runs in nix-daemon service afaiu)
