From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beets: replaygain gstreamer setup broken on unstable and master
Date: Tue, 02 Aug 2022 12:57:54 +0000
Message-ID: <184175.c1202489176@nixpkgs.nixlore.dev>
In-Reply-To: <184175@nixpkgs.nixlore.dev>
References: <184175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184175#issuecomment-1202489176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks the mopidy-youtube extension, with the same error:

```
Aug 02 08:39:44 wrk mopidy[1430]:     from mopidy import commands
Aug 02 08:39:44 wrk mopidy[1430]:   File "/nix/store/qdky761j3im8sn13rmpj11x4hy84rkqa-mopidy-with-extensions-3.3.0/lib/pyth>
Aug 02 08:39:44 wrk mopidy[1430]:     from mopidy.audio import Audio
Aug 02 08:39:44 wrk mopidy[1430]:   File "/nix/store/qdky761j3im8sn13rmpj11x4hy84rkqa-mopidy-with-extensions-3.3.0/lib/pyth>
Aug 02 08:39:44 wrk mopidy[1430]:     from .actor import Audio
Aug 02 08:39:44 wrk mopidy[1430]:   File "/nix/store/qdky761j3im8sn13rmpj11x4hy84rkqa-mopidy-with-extensions-3.3.0/lib/pyth>
Aug 02 08:39:44 wrk mopidy[1430]:     from mopidy.audio import tags as tags_lib
Aug 02 08:39:44 wrk mopidy[1430]:   File "/nix/store/qdky761j3im8sn13rmpj11x4hy84rkqa-mopidy-with-extensions-3.3.0/lib/pyth>
Aug 02 08:39:44 wrk mopidy[1430]:     from mopidy.internal.gi import GLib, Gst
Aug 02 08:39:44 wrk mopidy[1430]:   File "/nix/store/qdky761j3im8sn13rmpj11x4hy84rkqa-mopidy-with-extensions-3.3.0/lib/pyth>
Aug 02 08:39:44 wrk mopidy[1430]:     gi.require_version("Gst", "1.0")
Aug 02 08:39:44 wrk mopidy[1430]:   File "/nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/pytho>
Aug 02 08:39:44 wrk mopidy[1430]:     raise ValueError('Namespace %s not available' % namespace)
Aug 02 08:39:44 wrk mopidy[1430]: ValueError: Namespace Gst not available
Aug 02 08:39:44 wrk systemd[1]: mopidy.service: Main process exited, code=exited, status=1/FAILURE
Aug 02 08:39:44 wrk systemd[1]: mopidy.service: Failed with result 'exit-code'.
```
