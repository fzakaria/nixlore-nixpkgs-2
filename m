From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add option to delay renewal untill after other units
Date: Sat, 18 Mar 2023 17:27:39 +0000
Message-ID: <221363.c1474921260@nixpkgs.nixlore.dev>
In-Reply-To: <221363@nixpkgs.nixlore.dev>
References: <221363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221363#issuecomment-1474921260
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do you think of adding the time sync dependency by default

FYI, enabling `systemd-time-wait-sync.service` (thus adding `time-sync.target`) has some side effects.

`man systemd.special`:
> The service manager automatically adds dependencies of type After= for this target unit to all SysV init script service units with an LSB header referring to the "$time" facility, as well to all timer units with at least one OnCalendar= directive.

> This target provides stricter clock accuracy guarantees than time-set.target (see above), but likely requires network communication and thus introduces unpredictable delays.

IMHO, the issue that cert renewal before time is synced after boot is not common and I never have such issue. Will a retry after time is synced fix this issue? Does our acme module have a retry mechanism? I am not sure.
