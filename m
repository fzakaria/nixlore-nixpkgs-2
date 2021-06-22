From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kodi: updates
Date: Tue, 22 Jun 2021 00:47:05 +0000
Message-ID: <127173.c865439469@nixpkgs.nixlore.dev>
In-Reply-To: <127173@nixpkgs.nixlore.dev>
References: <127173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127173#issuecomment-865439469
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the `0.7.3` release of `jellyfin-kodi` the plugin stopped shipping its own version of the `websocket-client` `python` module and started pulling this library in as a dependency: https://github.com/jellyfin/jellyfin-kodi/compare/v0.7.2...v0.7.3

Running this PR introduces the following error:
```
2021-06-21 20:36:43.944 T:385896   ERROR <general>: EXCEPTION Thrown (PythonToCppException) : -->Python callback/script returned the following error<--
                                                    - NOTE: IGNORING THIS CAN LEAD TO MEMORY LEAKS!
                                                   Error Type: <class 'ModuleNotFoundError'>
                                                   Error Contents: No module named 'websocket'
                                                   Traceback (most recent call last):
                                                     File "/nix/store/cbqyg6hzn180yq61v7c5zj0q95dy5mkj-kodi-19.1-env/share/kodi/addons/plugin.video.jellyfin/service.py", line 21, in <module>
                                                       from entrypoint import Service  # noqa: E402
                                                     File "/nix/store/cbqyg6hzn180yq61v7c5zj0q95dy5mkj-kodi-19.1-env/share/kodi/addons/plugin.video.jellyfin/jellyfin_kodi/entrypoint/__init__.py", line 11, in <module>
                                                       from jellyfin import Jellyfin
                                                     File "/nix/store/cbqyg6hzn180yq61v7c5zj0q95dy5mkj-kodi-19.1-env/share/kodi/addons/plugin.video.jellyfin/jellyfin_kodi/jellyfin/__init__.py", line 10, in <module>
                                                       from .client import JellyfinClient
                                                     File "/nix/store/cbqyg6hzn180yq61v7c5zj0q95dy5mkj-kodi-19.1-env/share/kodi/addons/plugin.video.jellyfin/jellyfin_kodi/jellyfin/client.py", line 11, in <module>
                                                       from .ws_client import WSClient
                                                     File "/nix/store/cbqyg6hzn180yq61v7c5zj0q95dy5mkj-kodi-19.1-env/share/kodi/addons/plugin.video.jellyfin/jellyfin_kodi/jellyfin/ws_client.py", line 17, in <module>
                                                       import websocket  # noqa: E402,I201
                                                   ModuleNotFoundError: No module named 'websocket'
                                                   -->End of Python script error report<--
```
I'm at a loss. :thinking:
Is anyone available to look at this?
