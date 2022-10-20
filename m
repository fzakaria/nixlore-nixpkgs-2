From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: init at 4.0-beta3
Date: Thu, 20 Oct 2022 17:54:08 +0000
Message-ID: <196881.rc1000948302@nixpkgs.nixlore.dev>
In-Reply-To: <196881.patch.e149ae24298a@nixpkgs.nixlore.dev>
References: <196881@nixpkgs.nixlore.dev> <196881.patch.e149ae24298a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196881#discussion_r1000948302
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +, withX11 ? true
> +, withVulkan ? true
> +, withPulseaudio ? false
> +, withSpeechd ? false
> +, withDbus ? true
> +, withFontconfig ? true
> +, withUdev ? true
> +, withTouch ? (libXi != null)

Take both `withTouch` (which should default to `true` or `false`) and `libXi` unconditionally, then use `++ lib.optional withTouch libXi` in the `buildInputs` section. This way `libXi` is always valid, but not always depended upon.

You should similarly not unconditionally include e.g. `udev` in `buildInputs`, if `withUdev` is `false`.
