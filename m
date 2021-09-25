From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: 0.3.36 -> 0.3.38
Date: Sat, 25 Sep 2021 16:39:15 +0000
Message-ID: <139451.c927149084@nixpkgs.nixlore.dev>
In-Reply-To: <139451@nixpkgs.nixlore.dev>
References: <139451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139451#issuecomment-927149084
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about backporting the libcamera stuff, it works but seems a bit wonky still and there hasn't been a stable release of libcamera yet anyway.

Libcamera node(s) show up with this in configuration.nix, if you have supported devices connected:
```
    services.pipewire.media-session.config.media-session."session.modules".default = [
      "flatpak"
      "portal"
      # "v4l2" # this is the default and the same devices should show up via this plugin
      "libcamera"
      "suspend-node"
      "policy-node"
    ];
```

You'll also need to `chmod 777 /dev/media0` or the pipewire-media-session will segfault. Not sure what the proper way to handle this is, this workaround was mentioned in a pipewire upstream bug report. (if you don't add libcamera to the session modules it won't even attempt touching that file so everything will still work just fine by default)
