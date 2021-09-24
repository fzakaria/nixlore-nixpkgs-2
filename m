From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourse NixOS test keeps restarting discourse
Date: Fri, 24 Sep 2021 10:59:16 +0000
Message-ID: <138844.c926536453@nixpkgs.nixlore.dev>
In-Reply-To: <138844@nixpkgs.nixlore.dev>
References: <138844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138844#issuecomment-926536453
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To address both the original issue and possibly yours, @rnhmjoj: checking the timestamps in the log reveals that it's running _extremely_ slow:
- my desktop
  
  ```
  discourse # [    9.495618] systemd[1]: Finished discourse-postgresql.service.
  discourse # [    9.496474] systemd[1]: Starting discourse.service...
  ```

- ofborg
  
  ```
  discourse # [   17.131409] systemd[1]: Finished discourse-postgresql.service.
  discourse # [   17.136082] systemd[1]: Starting discourse.service...
  ```

- @ryantm's log
  
  ```
  discourse # [   78.778724] systemd[1]: Finished discourse-postgresql.service.
  discourse # [   78.802364] systemd[1]: Starting discourse.service...
  ```

This low performance points to virtualization extensions either being missing or disabled, unless the hardware is _really_ old (but even my low-specced X1 Carbon from 2015 reaches this point in less than 30 seconds). That would explain why you're seeing the error from the log - it times out:
```
MiniRacer::ScriptTerminatedError: JavaScript was terminated (either by timeout or explicitly)
```
