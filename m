From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 27 Jan 2022 04:57:24 +0000
Message-ID: <102547.c1022848597@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1022848597
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every single apps involving ALSA (pipewire.alsa.enable) seems to fail with `ALSA lib control.c:1464:(snd_ctl_open_conf) Unknown field libs`, which I believe is related to `49-pipewire-modules.conf` that this option generates:
```
pcm_type.pipewire {
  libs.native = /nix/store/iyahs9mbnbpwqbmwbgwf8vyaa1a6clfa-pipewire-0.3.43-lib/lib/alsa-lib/libasound_module_pcm_pipewire.so ;
  libs.32Bit = /nix/store/qcg48l2qxa4g8afw0xv5yhjihn35d4bl-pipewire-0.3.43-lib/lib/alsa-lib/libasound_module_pcm_pipewire.so ;
}
ctl_type.pipewire {
  libs.native = /nix/store/iyahs9mbnbpwqbmwbgwf8vyaa1a6clfa-pipewire-0.3.43-lib/lib/alsa-lib/libasound_module_ctl_pipewire.so ;
  libs.32Bit = /nix/store/qcg48l2qxa4g8afw0xv5yhjihn35d4bl-pipewire-0.3.43-lib/lib/alsa-lib/libasound_module_ctl_pipewire.so ;
}
```

I was able to find a workaround for this while I believe giving up 32Bit support:
```
pcm_type.pipewire {
  lib /nix/store/iyahs9mbnbpwqbmwbgwf8vyaa1a6clfa-pipewire-0.3.43-lib/lib/alsa-lib/libasound_module_pcm_pipewire.so ;
}
ctl_type.pipewire {
  lib /nix/store/iyahs9mbnbpwqbmwbgwf8vyaa1a6clfa-pipewire-0.3.43-lib/lib/alsa-lib/libasound_module_ctl_pipewire.so ;
}
```

However, I would like to know what would be a proper fix for this, and whether this is a problem on my end.
