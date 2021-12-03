From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shairport-sync group is unset
Date: Fri, 03 Dec 2021 05:58:49 +0000
Message-ID: <148386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148386
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shairport-sync module creates the `shairport-sync` user without a default group, running into https://github.com/NixOS/nixpkgs/pull/133166

enabling `services.shairport-sync` causes the following error:

```
error:
       Failed assertions:
       - users.users.shairport.group is unset. This used to default to
       nogroup, but this is unsafe. For example you can create a group
       for this user with:
       users.users.shairport.group = "shairport";
       users.groups.shairport = {};
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148386
