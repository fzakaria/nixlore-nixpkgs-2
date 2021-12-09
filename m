From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [hardening] systemd service permissions default to group "root" even with explicitly set user
Date: Thu, 09 Dec 2021 00:32:00 +0000
Message-ID: <148555.c989339503@nixpkgs.nixlore.dev>
In-Reply-To: <148555@nixpkgs.nixlore.dev>
References: <148555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148555#issuecomment-989339503
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt this is a bug I filed as a followup to your changes in #148543, but as far as I can tell the systemd documentation disagrees with the behavior that you have experienced:

https://man7.org/linux/man-pages/man5/systemd.exec.5.html#USER/GROUP_IDENTITY

> If no group is set, the default group of the user is used.

This also seems to match what I'm seeing in practice. The Grafana systemd unit file only sets User but not Group, but the process seems to run as the correct gid (not 0).

Could you double check your original findings? There might be some extra condition needed to end up with gid 0 that I haven't figured out, if you have a way to repro this would be appreciated!
