From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 06 Mar 2023 01:59:48 +0000
Message-ID: <216245.c1455313004@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1455313004
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to not be working anymore using the same config I had as last time.  Just `services.howdy.enable = true;` nothing else.
```sh
googlebot@ray ~> sudo su
[sudo] password for googlebot: Traceback (most recent call last):
  File "/nix/store/yiyrf0igvkax54spw0lqpgrwfr5gyq8g-howdy-unstable-2023-02-28/lib/security/howdy/compare.py", line 185, in <module>
    video_capture = VideoCapture(config)
  File "/nix/store/yiyrf0igvkax54spw0lqpgrwfr5gyq8g-howdy-unstable-2023-02-28/lib/security/howdy/recorders/video_capture.py", line 35, in __init__
    if not os.path.exists(self.config.get("video", "device_path")):
  File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/configparser.py", line 783, in get
    d = self._unify_values(section, vars)
  File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/configparser.py", line 1154, in _unify_values
    raise NoSectionError(section) from None
configparser.NoSectionError: No section: 'video'

nknown error: 
Sorry, try again.
[sudo] password for googlebot: Traceback (most recent call last):
  File "/nix/store/yiyrf0igvkax54spw0lqpgrwfr5gyq8g-howdy-unstable-2023-02-28/lib/security/howdy/compare.py", line 185, in <module>
    video_capture = VideoCapture(config)
  File "/nix/store/yiyrf0igvkax54spw0lqpgrwfr5gyq8g-howdy-unstable-2023-02-28/lib/security/howdy/recorders/video_capture.py", line 35, in __init__
    if not os.path.exists(self.config.get("video", "device_path")):
  File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/configparser.py", line 783, in get
    d = self._unify_values(section, vars)
  File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/configparser.py", line 1154, in _unify_values
    raise NoSectionError(section) from None
configparser.NoSectionError: No section: 'video'

nknown error: 
Sorry, try again.
[sudo] password for googlebot: Traceback (most recent call last):
  File "/nix/store/yiyrf0igvkax54spw0lqpgrwfr5gyq8g-howdy-unstable-2023-02-28/lib/security/howdy/compare.py", line 185, in <module>
    video_capture = VideoCapture(config)
  File "/nix/store/yiyrf0igvkax54spw0lqpgrwfr5gyq8g-howdy-unstable-2023-02-28/lib/security/howdy/recorders/video_capture.py", line 35, in __init__
    if not os.path.exists(self.config.get("video", "device_path")):
  File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/configparser.py", line 783, in get
    d = self._unify_values(section, vars)
  File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/configparser.py", line 1154, in _unify_values
    raise NoSectionError(section) from None
configparser.NoSectionError: No section: 'video'

nknown error: 
sudo: 3 incorrect password attempts
googlebot@ray ~ [1]> 
```
I don't know how PAM works but it is a bit strange that it says `3 incorrect password attempts` since I did not type anything at all.
