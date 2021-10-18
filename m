From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: fix hardware acceleration
Date: Mon, 18 Oct 2021 12:41:19 +0000
Message-ID: <108224.c945723768@nixpkgs.nixlore.dev>
In-Reply-To: <108224@nixpkgs.nixlore.dev>
References: <108224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108224#issuecomment-945723768
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the equivalent of this works as a workaround (Intel QSV via VAAPI):
```nix
{
  systemd.services.jellyfin.serviceConfig = {
    DeviceAllow = lib.mkForce [ "char-drm rw" ];
    PrivateDevices = lib.mkForce false;
  };
}
```

I did not seem to require the `video` group, as on my machine the device seems to be world-writable. Not sure what this depends on.

```console
$ ls -alh /dev/dri/renderD128
crw-rw-rw- 1 root render 226, 128 Oct 18 11:07 /dev/dri/renderD128
```
