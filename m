From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.gdbgui: 0.13.2.0 -> 0.13.2.1
Date: Mon, 20 Jul 2020 15:39:53 +0000
Message-ID: <93539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93539
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upon launching `gdbgui`, this message is printed:
> WARNING - WebSocket transport not available. Install gevent-websocket for improved performance.

After adding the dependency to `propagatedBuildInputs`, the message disappears, though I have not benchmarked performance.
I figure it is "better" as advertised.
___
###### Things done

Add gevent-websocket to propagatedBuildInputs to suppress the error message
and supposedly improve performance
___
Update gdbgui from [0.13.2.0 ](https://github.com/cs01/gdbgui/releases/tag/0.13.2.0)to [0.13.2.1](https://github.com/cs01/gdbgui/releases/tag/v0.13.2.1)
Add eventlet to `propagatedBuildInputs`
___
Closure size increase seems negligible/acceptable
```
/nix/store/sk3bc7v4md4z0hgszvblcl1v0i2pgxy1-gdbgui-0.13.2.0        3.0M  171.6M
/nix/store/cqnyp16jhin5c5agfryz96x1f978zicl-gdbgui-0.13.2.1        3.0M  176.8M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93539
base-commit: 800a3e510e8b24286b2d1eb0767b24fbff5cb4b2
