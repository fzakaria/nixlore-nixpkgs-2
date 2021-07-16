From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pantheon.elementary-files: 4.5.0 -> 6.0.0
Date: Fri, 16 Jul 2021 18:20:32 +0000
Message-ID: <130368.c881633322@nixpkgs.nixlore.dev>
In-Reply-To: <130368@nixpkgs.nixlore.dev>
References: <130368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130368#issuecomment-881633322
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason we need the patch is because on NixOS GSettings schemas are not installed to `/usr` so applications need to load them from `XDG_DATA_DIRS`. But if some app loads the GTK module from `files` to replace the file chooser with Pantheon-specific one, it cannot just modify the app's environment so it would not be able to find the settings schemas and crash. See https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-settings for more info.
