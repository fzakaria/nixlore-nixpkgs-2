From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Sat, 08 Jul 2023 16:12:32 +0000
Message-ID: <242009.c1627391225@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1627391225
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, the NixOS's Qt plugin handling has always looked odd to me. Qt is made in a way it expects all installed plugins to be accessible and picked up automatically. So e.g. you install a custom image format support plugin like kimageformats and it automatically gets used by all applications on your machine. For that to work, NixOS should have some kind of option like systemd.packages or dbus.packages so any Qt plugin the user or a module installs gets used by the entire system.

kparts (KDE's plugin system) seem to have an equivalent problem as Ark doesn't open text files on my machine (it should do that using the katepart when kate is installed).
