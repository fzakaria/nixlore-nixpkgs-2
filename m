From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotify-desktop
Date: Wed, 17 Nov 2021 18:49:32 +0000
Message-ID: <141552.c971871757@nixpkgs.nixlore.dev>
In-Reply-To: <141552@nixpkgs.nixlore.dev>
References: <141552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141552#issuecomment-971871757
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice, thank you - works for me

with `~/.config/gotify-desktop/config.toml` and my server (which has an open registration):
```ini
[gotify]
url = "wss://gotify.sum7.eu"
token = "SECRET"

[notification]
min_priority = 1  # optional, ignores messages with priority lower than given value
```

does we like to promote a systemd.unit user file? either?
 `~/.config/systemd/user/gotify-desktop.service`
```ini
[Unit]
Description=Desktop notification from gotify
PartOf=graphical-session.target
After=graphical-session.target

[Service]
ExecStart=/home/genofire/.nix-profile/bin/gotify-desktop
Restart=on-failure

[Install]
WantedBy=graphical-session.target
```

it would be okay for me, that you add me as maitainer, but i am reallly a nix beginner ....
