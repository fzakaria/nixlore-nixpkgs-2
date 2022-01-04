From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.kresd.listenPlain says it supports ListenStream syntax from systemd.socket but doesn't
Date: Tue, 04 Jan 2022 16:02:48 +0000
Message-ID: <153485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153485
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

> Name: services.kresd.listenPlain
> Description: What addresses and ports the server should listen on. For detailed syntax see ListenStream in man systemd.socket.

However, the following input is is rejected as "services.kresd.*: incorrect address specification":

```
services.kresd.listenPlain = [ "[fe80::1]:53%ofborg" ] 
``` 

### Expected behavior

I expected kresd to listen on fe80::1 on port 53 on the ofborg interface, as the documentation suggests should be possible.

I don't mind that it is impossible, but the documentation for this option isn't correct anymore.

### Notify maintainers

@vcunat 

nixos-unstable-small, rev 18c84ea816348e2a098390101b92d1e39a9dbd45

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153485
