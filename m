From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixopsUnstable broke after upgrade recently
Date: Sun, 26 Sep 2021 19:41:24 +0000
Message-ID: <139532.c927359356@nixpkgs.nixlore.dev>
In-Reply-To: <139532@nixpkgs.nixlore.dev>
References: <139532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139532#issuecomment-927359356
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 https://nixops.readthedocs.io/en/latest/manual/migrating.html is rather unclear about what needs to go in the new `./nixops.nix` besides `network.storage.legacy = {};`

From what I gather, it needs to include the entire deployment configuration, but even then I'm seeing some weird behavior, like `nixops ssh-for-each` not doing anything and

```console
ivan@tobati:~/nixops$ nixops check
Machines state:
+------+--------+----+-----------+----------+-----------+-------+-------+
| Name | Exists | Up | Reachable | Disks OK | Load avg. | Units | Notes |
+------+--------+----+-----------+----------+-----------+-------+-------+
+------+--------+----+-----------+----------+-----------+-------+-------+
Non machines resources state:
+------+--------+
| Name | Exists |
+------+--------+
+------+--------+
```

I'm not sure what I did that was relevant, (perhaps `nixops deploy --build-only`) but it seems to have gotten into a better state now:

```console
ivan@tobati:~/nixops$ nixops ssh-for-each uptime
m0...>  14:35:11  up 27 days 20:22,  0 users,  load average: 0.39, 0.37, 0.41
m3...>  14:35:11  up  22:15,  4 users,  load average: 0.81, 0.84, 0.76
m4...>  14:35:12  up 27 days 20:13,  0 users,  load average: 1.52, 1.20, 0.84
m5...>  14:35:13  up 33 days 18:13,  0 users,  load average: 0.05, 0.09, 0.09
m6...>  14:35:13  up 31 days 19:15,  0 users,  load average: 0.30, 0.36, 0.44
ivan@tobati:~/nixops$ nixops check
Machines state:
+------+--------+-----+-----------+----------+----------------+---------------------------+-------+
| Name | Exists | Up  | Reachable | Disks OK | Load avg.      | Units                     | Notes |
+------+--------+-----+-----------+----------+----------------+---------------------------+-------+
| m0   | Yes    | Yes | Yes       | N/A      | 1.57 0.89 0.60 |                           |       |
| m3   | Yes    | Yes | Yes       | N/A      | 0.44 0.62 0.69 | dev-fuse.device [running] |       |
| m4   | Yes    | Yes | Yes       | N/A      | 0.55 0.87 0.78 |                           |       |
| m5   | Yes    | Yes | Yes       | N/A      | 0.00 0.04 0.07 | m3-scratch.mount [failed] |       |
|      |        |     |           |          |                | scratch.mount [failed]    |       |
| m6   | Yes    | Yes | Yes       | N/A      | 0.39 0.36 0.43 | m3-scratch.mount [failed] |       |
|      |        |     |           |          |                | m4-scratch.mount [failed] |       |
+------+--------+-----+-----------+----------+----------------+---------------------------+-------+
Non machines resources state:
+------+--------+
| Name | Exists |
+------+--------+
+------+--------+

```
