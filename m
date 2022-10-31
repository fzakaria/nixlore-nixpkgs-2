From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extraFlags in nixos containers can't handle values with spaces
Date: Mon, 31 Oct 2022 23:57:00 +0000
Message-ID: <198857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198857
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A container would fail to start with the following `extraFlags`:

```
    extraFlags = [
      "--system-call-filter='bpf keyctl'"
    ]
```

The argument value gets split into two separate arguments. I've tried many forms of escaping without luck.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198857
