From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: install udev rules for HID controllers
Date: Fri, 10 Jul 2020 15:44:03 +0000
Message-ID: <92854.c656743353@nixpkgs.nixlore.dev>
In-Reply-To: <92854@nixpkgs.nixlore.dev>
References: <92854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92854#issuecomment-656743353
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, upstream would install the udev file for every distro:

https://github.com/mixxxdj/mixxx/blob/bff45d7d3a5ecb4e0856af521e70b3406c4e424f/SConscript#L399-L400

and to the correct path:

https://github.com/mixxxdj/mixxx/blob/bff45d7d3a5ecb4e0856af521e70b3406c4e424f/SConscript#L384

It should be in `libdir` (a.k.a. `unix_lib_path`), `/etc` is reserved for administrators, see https://www.freedesktop.org/software/systemd/man/udev.html#Rules%20Files
