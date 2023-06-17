From: "TeamLinux01" <TeamLinux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Programs.steam missing Network Transfer firewall port option.
Date: Sat, 17 Jun 2023 17:21:55 +0000
Message-ID: <238305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238305
X-GitHub-Login: TeamLinux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Valve has added the ability to send game installs from one machine to another on the same network. This newer functionality requires port 24070/TCP to be open on the host machine.

https://help.steampowered.com/en/faqs/view/46BD-6BA8-B012-CE43 describes the feature and mentions the port.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Requires two computers running Steam.
2. The host Steam on NixOS needs to have the game fully downloaded.
3. The client Steam needs to be on the same network as the host.
4. The network transfer feature has to be enabled on both machines.
5. Start downloading the game on the client that is downloaded on the host.
6. It tries to establish the transfer but never sends data.

### Expected behavior
Either enabling Steam via programs.steam.enable should open this new port automatically or a new setting of programs.steam.networkTransfer.openFirewall = true; should be created 
to open the port.

### Notify maintainers

@nrdxp @ilian

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238305
