From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Thu, 09 Mar 2023 00:25:00 +0000
Message-ID: <169116.c1461076162@nixpkgs.nixlore.dev>
In-Reply-To: <169116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#issuecomment-1461076162
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the `dbus` addition increases the initrd size by roughly 700K and is only required for the `flushBeforeStage2` support... That should probably be optional. It *is* required if you want to use `networkctl` within the emergency shell or something, so it should probably always be enabled when networkd is enabled, but it probably shouldn't be otherwise.
