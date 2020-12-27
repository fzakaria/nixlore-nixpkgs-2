From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentabletdriver: init at 0.4.2/add module
Date: Sun, 27 Dec 2020 04:25:57 +0000
Message-ID: <107638.c751424671@nixpkgs.nixlore.dev>
In-Reply-To: <107638@nixpkgs.nixlore.dev>
References: <107638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107638#issuecomment-751424671
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package works (finally) but it needs some preparation for it to actually work:

- Blacklist `hid-ulogic` module
- Start `OpenTabletDriver.Daemon`, can be done as a systemd user service
- Needs to add the udev rules by using `service.udev.packages = [ opentabletdriver.udev ];`
- *I am not sure about this one* needs to use `libinput` by setting `services.x11.libinput.enable = true;` (or at least make libinput as the default driver for tablets)

Except for the last one (that I think it is too invasive) I think I can set a module, something like `hardware.opentabletdriver.enable` that could do the first 3 parts for you. I just don't know if I should create in this PR or in another PR. WDYT :thinking: ?
