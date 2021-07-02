From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.31
Date: Fri, 02 Jul 2021 21:07:55 +0000
Message-ID: <128540.c873257002@nixpkgs.nixlore.dev>
In-Reply-To: <128540@nixpkgs.nixlore.dev>
References: <128540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128540#issuecomment-873257002
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arcnmx no, the db is new. It's even in the highlights section of the release notes: https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/0.3.31 (Speaking of which, please add the release notes link in the "motivation for this change" section in PRs like this). The work for it was started months ago, but the merge request for adding it to master is quite recent: https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/779 .

You're right that it should not block the PR if coming up with an implementation isn't a quick fix. At the very least it should not introduce any major regressions. I just figured that adding `extraDeviceQuirks` and `extraAdapterQuirks` that simply get appended to the respective lists would be a decently simple fix? Something like:

```
environment.etc."pipewire/media-session.d/bluez-hardware.conf" =
  mkIf config.services.pipewire.pulse.enable {
    source = json.generate "bluez-hardware.conf" ({
      "bluez5.features.device" = defaults.bluez-hardware."bluez5.features.device" ++ cfg.extraDeviceQuirks;
      "bluez5.features.adapter" = defaults.bluez-hardware."bluez5.features.adapter" ++ cfg.extraAdapterQuirks;
      "bluez5.features.kernel" = defaults.bluez-hardware."bluez5.features.kernel";
    });
};
```

In the long run we should come up with something that does not require manual maintenance if new keys are added to the db though.

Removing devices from the quirks list seems like something that is not needed often, but I can easily imagine people finding devices that are not listed in the upstream db but are in some way broken.
