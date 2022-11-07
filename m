From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] itd: init at 0.0.9
Date: Mon, 07 Nov 2022 21:41:07 +0000
Message-ID: <200093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200093
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that (in my experience) the itd.toml file appears to be required for this to work.

###### Description of changes

Init itd at 0.0.9, 

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I tested that the application works, including connecting to a pinetime device, reading out sensors and uploading new firmware and resources (the main reason to package this application is due to resource upload being supported by ITD, while it isn't (yet) in gadgetbridge).

There's some funky behavior on the pinetime, but nothing much to worry about, I think (step count being wrong, mainly). Updating firmware worked mostly fine, other than the pinetime not rebooting after the firmware update (but I give it a good chance that's just a bug in the software, nothing to do with the packaging here).

I disabled the GUI build for now, it could probably easily be enabled by adding some dependencies, haven't tried that. Since I don't care too much about running this for long, I also haven't done anything with the systemd service definition.

ITD stands for InfiniTime Daemon, I think.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/200093
base-commit: cf2b292717e77d5872f3ed7dd5304c39230f9980
