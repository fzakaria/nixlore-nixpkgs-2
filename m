From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FR: oci-containers.nix should fetch latest version of a container when :latest tag is selected
Date: Mon, 11 Nov 2024 09:45:22 +0000
Message-ID: <172765.c2467683567@nixpkgs.nixlore.dev>
In-Reply-To: <172765@nixpkgs.nixlore.dev>
References: <172765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172765#issuecomment-2467683567
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnjameswhitman : You can do this:

```
systemd.timers.podman-auto-update.wantedBy = [ "multi-user.target" ];
```

You can also change  e.g. the timerConfig.OnCalendar that way. Not 100% though if this is correct. It might also need to be timers.target instead. The unit is available from the podman package and you can enable it using nixos options.

Note: I never used it, since I run rootless podman containers and would need the podman-auto-update to run as the user, too. I never got that to work.
