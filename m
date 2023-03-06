From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 06 Mar 2023 23:31:02 +0000
Message-ID: <216245.c1457211299@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1457211299
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I get the same error as before
```sh
googlebot@ray ~ [1]> sudo su
[sudo] password for googlebot: Traceback (most recent call last):
  File "/nix/store/pk915qzpwq122xhx8xiwg3iy27iryf4m-howdy-unstable-2023-02-28/lib/security/howdy/compare.py", line 185, in <module>
    video_capture = VideoCapture(config)
  File "/nix/store/pk915qzpwq122xhx8xiwg3iy27iryf4m-howdy-unstable-2023-02-28/lib/security/howdy/recorders/video_capture.py", line 35, in __init__
    if not os.path.exists(self.config.get("video", "device_path")):
  File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/configparser.py", line 783, in get
    d = self._unify_values(section, vars)
  File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/configparser.py", line 1154, in _unify_values
    raise NoSectionError(section) from None
configparser.NoSectionError: No section: 'video'
```
This is the config I'm using.
```nix
{
  services.howdy.enable = true;

  nixpkgs.overlays = [
    (final: prev: {
      howdy = prev.howdy.overrideAttrs (old: {
        src = prev.fetchFromGitHub {
          owner = "fufexan";
          repo = "howdy";
          rev = "dceebf0f194e55429baaf9696ed5ae38ab9ddf92";
          hash = "sha256-6C8AqB83pJ5LMq+0JdsrMfkGNxxn1uv8jfoCe8BAGeY=";
        };
      });
    })
  ];
}
```
