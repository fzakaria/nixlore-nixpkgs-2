From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd loads graphics driver too late
Date: Fri, 25 Nov 2022 15:20:42 +0000
Message-ID: <202846.c1327622631@nixpkgs.nixlore.dev>
In-Reply-To: <202846@nixpkgs.nixlore.dev>
References: <202846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202846#issuecomment-1327622631
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe just tweaking the udev rule a bit to trigger `90-vconsole.rules` again after the module load is the right fix

That would be great, but I can't figure it out: looking at udev debug logs, the only event emitted for `vtcon0` is the initial `add`. I tried adding the same rule for the `amdgpu` device and for `fb*` devices, but in both cases `systemd-vconsole-setup` fails.

> why we need **both** a service and a udev rule to get the console right

I think the udev rule is for initialising the vconsole as soon as it appears, while the service is for reconfiguring it when changes are made to vconsole.conf.
