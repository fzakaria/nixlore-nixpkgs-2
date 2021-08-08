From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber
Date: Sun, 08 Aug 2021 07:23:46 +0000
Message-ID: <106128.c894755698@nixpkgs.nixlore.dev>
In-Reply-To: <106128@nixpkgs.nixlore.dev>
References: <106128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106128#issuecomment-894755698
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wants to try out WirePlumber, the steps are as below:

1. Build the WirePlumber package
2. Copy the `etc` and `share` directories to somewhere writable: `cp result/etc result/share ./ -r`
   - You can alternatively copy `result/etc/wireplumber` and `result/share/wireplumber` into somewhere you can write to, you don't need to copy the entire `etc` directory
3. Make the new `etc` and `share` directories writable using chmod: `chmod 755 ./etc ./share -R`
4. Set the config and data dirs: `export WIREPLUMBER_CONFIG_DIR="$PWD/etc/wireplumber" WIREPLUMBER_DATA_DIR="$PWD/share/wireplumber"`
5. Stop pipewire-media-session: `systemctl stop --user pipewire-media-session`
6. Launch WirePlumber: `result/bin/wireplumber [-c configfile]`
   - Default configfile is `$WIREPLUMBER_CONFIG_DIR/wireplumber.conf`

You don't need to modify any existing PipeWire configuration to try out WirePlumber.

You can then e.g. try changing the volume with `result/bin/wpctl` or launching scripts with `result/bin/wpexec`.
