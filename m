From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FR: oci-containers.nix should fetch latest version of a container when :latest tag is selected
Date: Mon, 11 Nov 2024 00:54:57 +0000
Message-ID: <172765.c2467034524@nixpkgs.nixlore.dev>
In-Reply-To: <172765@nixpkgs.nixlore.dev>
References: <172765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172765#issuecomment-2467034524
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also wondering about `podman auto-update`. It seems like the timer and service are present (e.g. run `systemctl show podman-auto-update.timer`), but if I try to enable it I get an error:

```shell
$ sudo systemctl enable podman-auto-update.timer

Failed to enable unit: File /etc/systemd/system/timers.target.wants/podman-auto-update.timer: Read-only file system
```

The error isn't too surprising if it's trying to link something in `/nix/store`. You could manually recreate the timer and service in your config, but I figure there should be a way to just enable units and timers that come with a package.
