From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpd: support passwords in separate files
Date: Sun, 10 Jan 2021 21:32:55 +0000
Message-ID: <107508.c757547501@nixpkgs.nixlore.dev>
In-Reply-To: <107508@nixpkgs.nixlore.dev>
References: <107508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107508#issuecomment-757547501
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sohalt @doronbehar This breaks the mpd service if `services.mpd.credentials` is empty, the generated exec-pre script ends up like so:
```
#!/nix/store/zcl19h06322c3kss6bvf05w2pxg4kfll-bash-4.4-p23/bin/bash
set -euo pipefail
install -m 600 /nix/store/5gklrsfnwmljgl28srlrf165c3ypsmkz-mpd.conf /run/mpd/mpd.conf
/nix/store/y100hz2wmq402bq58jrmam4b0qyb4jmv-replace-2.24/bin/replace-literal -fe  /run/mpd/mpd.conf
```
Which obviously fails.
