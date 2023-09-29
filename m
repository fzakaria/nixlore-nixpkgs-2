From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: suggest using `--runtime` on `systemctl edit`
Date: Fri, 29 Sep 2023 10:23:32 +0000
Message-ID: <252766.c1740659752@nixpkgs.nixlore.dev>
In-Reply-To: <252766@nixpkgs.nixlore.dev>
References: <252766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252766#issuecomment-1740659752
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, IIRC NixOS places all systemd units directly in /etc/systemd/system/, which means --full --runtime won't work either, since /etc/ has higher precedence than /run/.

With e.g.[1]

```
# /run/systemd/system/libvirtd.service.d/override.conf
[Service]
ExecStart=
ExecStart=/bin/sh -c 'echo hello world'
```

the service only prints "hello world" and exits. AFAIU `override.conf` - as a drop-in unit - has a higher precedence than `/etc/systemd/libvirtd.service`?[2]
Also, I do have another drop-in for libvirtd in `/etc/systemd/system/libvirtd.conf.d`, however the `/run` drop-in also takes precedence over that one because e.g. `systemctl cat` shows me the "real path" (i.e. the symlink target in this case) of it which is `/nix/store/a1vv9whq806yvr3dl6a9dixqs1i83zg2-system-units/libvirtd.service.d/overrides.conf`. And AFAIU `/run` takes precedence over arbitrary locations[3].

So the NixOS case seems fine because the module is the only thing that is supposed to write into `/etc/systemd`[4].

But I see why this will get a little more complicated than I anticipated when submitting against upstream. Is the TG group publicly joinable? Would be interested in at least following the discussion.

[1] The lines were edited via `systemctl edit --runtime libvirtd`
[2] From `systemd.unit(5)`: "Drop-in files under any of these directories take precedence over unit files wherever located."
[3] From `systemd.unit(5)`: "Multiple drop-in files with __different names__ are applied in lexicographic order, regardless of which of the directories they reside in." (emphasis mine)
[4] Obviously you can override stuff on your own, but then you're leaving the supported paths of NixOS
