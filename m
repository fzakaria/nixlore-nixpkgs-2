From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System-wide GStreamer installation lacks access to basic plugins
Date: Sun, 22 Jan 2023 12:07:16 +0000
Message-ID: <187765.c1399466703@nixpkgs.nixlore.dev>
In-Reply-To: <187765@nixpkgs.nixlore.dev>
References: <187765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187765#issuecomment-1399466703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another way to fix the issue, would be ot propagate the variable GST_PLUGIN_SYSTEM_PATH_1_0 in the user environment (again, I have no clue, why this variable is set correctly in the nix-shell environment, but not in my normal system).

Installing libraries system-wide is not supported: https://nixos.wiki/wiki/FAQ#I_installed_a_library_but_my_compiler_is_not_finding_it._Why.3F

While GStreamer has stable ABI, the plug-ins may depend on various libraries and if those are not compatible with a program loading the plug-in, it may cause issues.

I am not even sure why does `gst-inspect-1.0` see plug-ins in `NIX_PROFILES`. Those should not be picked up by apps so there is no reason to have them picked up by the tool either.

> However /run/current-system/sw/lib/gstreamer-1.0 lacks two important plugin files: libgstcoreelements.so and libgstcoretracers.so

`gst_all_1.gstreamer` has a `bin` output so unless you explicitly use `gst_all_1.gstreamer.out` in `environment.systemPackages`, the `bin` output is what will end up in the environment.

But seriously, I would recommend using `nix-shell` for testing and wrapping whatever programs you use so that they are always in sync with the libraries used by GStreamer.
