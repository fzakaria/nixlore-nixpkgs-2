From: "RyanCargan" <RyanCargan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudioFull: pacmd cannot connect to daemon
Date: Thu, 23 Jun 2022 11:25:35 +0000
Message-ID: <177915.c1164290836@nixpkgs.nixlore.dev>
In-Reply-To: <177915@nixpkgs.nixlore.dev>
References: <177915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177915#issuecomment-1164290836
X-GitHub-Login: RyanCargan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I removed wrapGAppsHook from pulseaudio's nativeBuildInputs and nixos-rebuild the system. After a reboot, the warning disappeared from pulseaudio's log, and pacmd works fine.

@Yarny0 Do you mind if I ask about the specific way you removed it?

`hardware.pulseaudio.package = pkgs.pulseaudioFull.override { bluetoothSupport = false; };` ?

`hardware.pulseaudio.package = pkgs.pulseaudioFull.overrideAttrs (prev: { nativeBuildInputs = utils.removePackagesByName prev.nativeBuildInputs [ wrapGAppsHook ]; });` ?

Custom fork?
