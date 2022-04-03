From: "ThePurox" <ThePurox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{jitsi-meet,prosody}: Reload prosody after switch
Date: Sun, 03 Apr 2022 16:45:24 +0000
Message-ID: <167013.c1086905192@nixpkgs.nixlore.dev>
In-Reply-To: <167013@nixpkgs.nixlore.dev>
References: <167013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167013#issuecomment-1086905192
X-GitHub-Login: ThePurox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be better to use `reloadTriggers` rather than `reloadIfChanged` to have package updates work properly

As far as `grep` is concerned `reloadTriggers` are not used in any nixpkg. So I don't know how to use it properly. Do I just change ```systemd.services.prosody.reloadIfChanged = mkIf cfg.prosody.enable true;``` to ```systemd.services.prosody.reloadTriggers = mkIf cfg.prosody.enable ["prosody"];```?
