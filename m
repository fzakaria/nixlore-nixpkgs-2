From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `services.plex.package` has no effect on the version run
Date: Fri, 27 Aug 2021 08:17:14 +0000
Message-ID: <135724.c907018988@nixpkgs.nixlore.dev>
In-Reply-To: <135724@nixpkgs.nixlore.dev>
References: <135724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135724#issuecomment-907018988
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same happens with `name = "plex-${version}"`.

```
  services.plex = {
    enable = true;
    package = pkgs.plex.overrideAttrs (x: let
        version = "1.24.1.4931-1a38e63c6";
        sha1 = "7d0751f7efaa7b5fc9ac2a3cdb130712db6b6d89";
      in {
        name = "plex-${version}";
        src = pkgs.fetchurl {
          url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_amd64.deb";
          inherit sha1;
        };
      }
    );
  };
```

```
● plex.service - Plex Media Server
     Loaded: loaded (/nix/store/n1vfyhbw98cvy3dkhcv3q2cyrrawcblv-unit-plex.service/plex.service; enabled; vendor preset: enabled)
     Active: active (running) since Fri 2021-08-27 10:14:06 CEST; 1min 27s ago
    Process: 3996662 ExecStartPre=/nix/store/lh6wxvjvwq0pvk2yi6w8hw6687212mfn-plex-run-prestart (code=exited, status=0/SUCCESS)
   Main PID: 3996664 (chrootenv)
         IP: 1.7M in, 323.7K out
         IO: 0B read, 0B written
      Tasks: 129 (limit: 38410)
     Memory: 945.4M
        CPU: 55.372s
     CGroup: /system.slice/plex.service
             ├─3996664 /nix/store/pakqylpxaspsh7l5hm9xisy6pbw2rlnw-chrootenv/bin/chrootenv /nix/store/hw943lpnn2dvffps900rxxwq6b7la7y6-plexmediaserver-init /
             ├─3996668 /nix/store/whcizl7j33carha01081qi704xcz95i5-plexmediaserver-1.23.1.4602-280ab6053/lib/plexmediaserver/Plex Media Server
             ├─3997160 Plex Plug-in [com.plexapp.system] /nix/store/whcizl7j33carha01081qi704xcz95i5-plexmediaserver-1.23.1.4602-280ab6053/lib/plexmediaserver/Resources/Plu>
             ├─3997591 /nix/store/whcizl7j33carha01081qi704xcz95i5-plexmediaserver-1.23.1.4602-280ab6053/lib/plexmediaserver/Plex Tuner Service /nix/store/whcizl7j33carha01>
             ├─3997618 Plex Plug-in [com.plexapp.agents.imdb] /nix/store/whcizl7j33carha01081qi704xcz95i5-plexmediaserver-1.23.1.4602-280ab6053/lib/plexmediaserver/Resource>
             ├─4000731 /nix/store/whcizl7j33carha01081qi704xcz95i5-plexmediaserver-1.23.1.4602-280ab6053/lib/plexmediaserver/Plex Media Scanner --generate --chapter-thumbs->
             └─4000732 /nix/store/whcizl7j33carha01081qi704xcz95i5-plexmediaserver-1.23.1.4602-280ab6053/lib/plexmediaserver/Plex Transcoder -codec:v hevc -skip_frame:v nok>
```

I checked the version through `ps aux` and the Web UI: the server is running the old, outdated version.

I also tried to force a garbage collection to remove the old version from the system but, funnily enough, it doesn't get removed. Somehow, it's still used.
