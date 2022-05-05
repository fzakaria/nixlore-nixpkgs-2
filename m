From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Bluetooth not working (seems to be a bluez issue)
Date: Thu, 05 May 2022 08:16:26 +0000
Message-ID: <170573.c1118287349@nixpkgs.nixlore.dev>
In-Reply-To: <170573@nixpkgs.nixlore.dev>
References: <170573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170573#issuecomment-1118287349
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run tmpfs on root, and as `/var/lib/bluetooth` doesn't exist, I got the same problem

For now, @zendo 's workaround seems to work, in this declarative form:

```nix
{...}: {
  systemd.tmpfiles.rules = [
    "d /var/lib/bluetooth 700 root root - -"
  ];
  systemd.targets."bluetooth".after = ["systemd-tmpfiles-setup.service"];
}
```
