From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dbus: Clean up
Date: Thu, 17 Nov 2022 22:44:14 +0000
Message-ID: <201647.r1185208103@nixpkgs.nixlore.dev>
In-Reply-To: <201647@nixpkgs.nixlore.dev>
References: <201647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201647#pullrequestreview-1185208103
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, though I'd suggest grouping the options as follows:
- `environment.systemPackages` with `security.wrappers.*` (these add stuff to PATH)
- `environment.etc.*` with `environment.pathsToLink` (these set up /etc and /share)
- `users.*`
- `systemd.packages` with the other `systemd.*` options
- `services.dbus.*`

Reviewed-by: m-bdf <m-bdf@users.noreply.github.com>
