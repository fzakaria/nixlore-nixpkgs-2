From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `NIXOS_OZONE_WL` not working with 1Password
Date: Thu, 30 Mar 2023 23:34:50 +0000
Message-ID: <223929.c1491096054@nixpkgs.nixlore.dev>
In-Reply-To: <223929@nixpkgs.nixlore.dev>
References: <223929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223929#issuecomment-1491096054
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Ozone flags don’t get added when `NIXOS_OZONE_WL` is set, so 1Password is rendering through XWayland instead of Wayland directly. This is because the flag we add relies on being executed in a shell wrapper (shell variable expansion) but 1Password GUI uses a binary wrapper.
