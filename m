From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Laptop Reboots on high disk usage.
Date: Mon, 15 Mar 2021 22:49:13 +0000
Message-ID: <116484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116484
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am largely tracking this for the help of anyone else who runs into this and a place to keep my debugging notes. This occured quite reliably while downloading Google Takeout archives at 50MiB/s. The chance of occurance could be increased by running baobab at the same time.

Eventually my GNOME 3 desktop would lock up, then the system would reboot a couple of minutes later. Looking at `journalctl -b -1` reveals nothing. It appears that the logs leading up to the reboot could not be flushed to disk. The shutdown appears to be unclean because ext4 has some cleanup to do on boot.

Current questions:

- [ ] What is triggering the reboot?
- [ ] Is there a way to ensure that logs are flushed to disk before the reboot?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116484
