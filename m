From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.video.hidpi.enable fails to set the console font early with systemd stage 1
Date: Sat, 04 Jun 2022 19:21:04 +0000
Message-ID: <172403.c1146672347@nixpkgs.nixlore.dev>
In-Reply-To: <172403@nixpkgs.nixlore.dev>
References: <172403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172403#issuecomment-1146672347
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works though.

```nix
{
  boot.initrd.systemd.additionalUpstreamUnits = [ "systemd-vconsole-setup.service" ];
  boot.initrd.systemd.storePaths = [ config.console.font ];
}
```

It’s a little jarring in that the font is changed about a second *before* the framebuffer resolution is changed, so it’s temporarily huge. Ideally those would happen simultaneously. But at least they both happen in time for the LUKS prompt.
