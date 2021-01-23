From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: mark audio backend libs as optional, add missing plugin libs
Date: Sat, 23 Jan 2021 13:14:29 +0000
Message-ID: <110582.c766017133@nixpkgs.nixlore.dev>
In-Reply-To: <110582@nixpkgs.nixlore.dev>
References: <110582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110582#issuecomment-766017133
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Adding such an option might be useful to avoid having to include PulseAudio and JACK on a system where reaper exclusively manages the audio device through ALSA.
> 
> This would mean we would only need an option like disablePulseAudio. I want to avoid adding options for things no one uses or tests.

I don't see why we should add an option for only one of the two backends that are marked as optional in the `readme-linux.txt` inside the binary tarball.
I think the `jackSupport` and `pulseaudioSupport` options make most sense to me instead of inverting the option since it is consistent with many existing packages that use JACK or PulseAudio. Examples include:
- https://github.com/NixOS/nixpkgs/blob/d8d06d1cec862335f303d823dea6753488b8c944/pkgs/applications/audio/fmit/default.nix#L3
- https://github.com/NixOS/nixpkgs/blob/e2fcf81d2a312f0bf83a7939988db2e63f79cf9f/pkgs/applications/audio/cmus/default.nix#L7-L10
- https://github.com/NixOS/nixpkgs/blob/e2fcf81d2a312f0bf83a7939988db2e63f79cf9f/pkgs/applications/audio/moc/default.nix#L5-L6
