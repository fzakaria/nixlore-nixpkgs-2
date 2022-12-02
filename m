From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos-22.11] pulseaudio bluetooth broken: Could not create aptX capsfilter element
Date: Fri, 02 Dec 2022 20:06:04 +0000
Message-ID: <203919.c1335786936@nixpkgs.nixlore.dev>
In-Reply-To: <203919@nixpkgs.nixlore.dev>
References: <203919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203919#issuecomment-1335786936
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to self: it looks like some state can be left in `/var/lib/bluetooth` that prevents an otherwise working setup from using a2dp profile (`pactl list cards | grep a2dp` lists the profile as unavailable). Workaround `sudo systemctl stop bluetooth && sudo mv /var/lib/bluetooth{,.bak} && reboot`. Followed by re-pairing device(s).
