From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neworking.defaultGateway6 is not stateful across reboots
Date: Tue, 21 Sep 2021 20:00:42 +0000
Message-ID: <138838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138838
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Adding
```
...
networking.defaultGateway6 = {
  address = "<address>";
  interface = "<interface>";
  metric = "<metric>";
};
...
```
to the NixOS config and running `nixos-rebuild switch` results in a `netstat -6 -rn -f inet6` entry,
```
...
::/0                           <address>           UG   <metric> 5      0 <interface>
...
```
that does not persist after a reboot. In my case in particular this causes IPv6 to stop working on my machine.

### Expected behavior
`netstat` entry remains and IPv6 continues to work across boots.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138838
