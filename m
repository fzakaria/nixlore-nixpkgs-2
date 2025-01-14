From: "garyvdm" <garyvdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System-wide GStreamer installation lacks access to basic plugins
Date: Tue, 14 Jan 2025 10:51:15 +0000
Message-ID: <187765.c2589596194@nixpkgs.nixlore.dev>
In-Reply-To: <187765@nixpkgs.nixlore.dev>
References: <187765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187765#issuecomment-2589596194
X-GitHub-Login: garyvdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not even sure why does gst-inspect-1.0 see plug-ins in NIX_PROFILES. Those should not be picked up by apps so there is no reason to have them picked up by the tool either.

This happens because we have a wrapper for all bins in `gst_all_1.gstreamer.bin` that adds `$NIX_PROFILES/lib/gstreamer-1.0` to `$GST_PLUGIN_SYSTEM_PATH_1_0`: [pkgs/development/libraries/gstreamer/core/default.nix#L124 ](https://github.com/NixOS/nixpkgs/blob/0b7a408dae201d11c6db68220e496d20ca23e156/pkgs/development/libraries/gstreamer/core/default.nix#L124)
