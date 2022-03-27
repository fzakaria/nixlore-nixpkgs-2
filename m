From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Sun, 27 Mar 2022 14:55:46 +0000
Message-ID: <163075.rc835919554@nixpkgs.nixlore.dev>
In-Reply-To: <163075.patch.269ae36c5cc9@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev> <163075.patch.269ae36c5cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#discussion_r835919554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -344,6 +344,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - It is now possible to specify wordlists to include as handy to access environment variables using the `config.environment.wordlist` configuration options.
>  
> +- GNOME now defaults to using pipewire only, whereas before the default configuration would lead to both pulseaudio and pipewire being enabled. This should fix some issues that arose due to the two being enabled before.

The issues have been resolved so I would write something like:

> GNOME module now enables PipeWire as the audio server instead of PulseAudio. Shims for ALSA and PulseAudio for apps that do not yet support PipeWire natively are enabled as well. This should, among other things, improve out-of-the-box support for Bluetooth audio devices.
