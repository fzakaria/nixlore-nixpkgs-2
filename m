From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.enaml: 0.16.0 -> 0.16.1
Date: Mon, 08 May 2023 07:49:33 +0000
Message-ID: <230492.c1537910016@nixpkgs.nixlore.dev>
In-Reply-To: <230492@nixpkgs.nixlore.dev>
References: <230492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230492#issuecomment-1537910016
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inkcut starts, though shows some suspicious things in the logs:
```
/nix/store/6hsh850w2l6kyqvkj18vpbiwmg1ywshz-inkcut-2.1.5/lib/python3.10/site-packages/inkcut/device/plugin.py:349: MissingMemberWarning: _default_ method _default_protocol on <class 'inkcut.device.plugin.Device'> does not match any member defined on the Atom object. Existing members are: {'name': <atom.scalars.Str object at 0x7ff2b81dd2d0>, 'manufacturer': <atom.scalars.Str object at 0x7ff2b81dd430>, 'model': <atom.scalars.Str object at 0x7ff2b81dd590>, 'custom': <atom.scalars.Bool object at 0x7ff2b05a5940>, 'area': <atom.instance.Instance object at 0x7ff2b05a59e0>, 'declaration': <atom.typed.Typed object at 0x7ff2b05a5a80>, 'protocols': <atom.list.List object at 0x7ff2b81dd900>, 'transports': <atom.list.List object at 0x7ff2b81dd9b0>, 'filters': <atom.list.List object at 0x7ff2b81dda60>, 'connection': <atom.instance.Instance object at 0x7ff2b05a5d00>, 'jobs': <atom.list.List object at 0x7ff2b81ddc70>, 'queue': <atom.list.List object at 0x7ff2b81dddd0>, 'job': <atom.instance.Instance object at 0x7ff2b05a5ee0>, 'config': <atom.instance.Instance object at 0x7ff2b05a5f80>, 'position': <atom.containerlist.ContainerList object at 0x7ff2b81ddfe0>, 'origin': <atom.containerlist.ContainerList object at 0x7ff2b81de090>, 'busy': <atom.scalars.Bool object at 0x7ff2b05a6020>, 'status': <atom.scalars.Str object at 0x7ff2b81de140>}
...
2023-05-07 16:56:28,000 | WARNING | inkcut | Plugin inkcut.device failed to load state: Traceback (most recent call last):
  File "/nix/store/6hsh850w2l6kyqvkj18vpbiwmg1ywshz-inkcut-2.1.5/lib/python3.10/site-packages/inkcut/core/models.py", line 199, in _bind_observers
    self.__setstate__(state)
TypeError: The 'device' member on the 'DevicePlugin' object must be of type '(Device)'. Got object of type 'atom.catom.atomlist' instead.
```
haven't looked into whether that's actually a problem, and if it is, whether that's due to enaml.
