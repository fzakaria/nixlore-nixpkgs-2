From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner fails with "Could not find a part of the path '/proc/1/cgroup'"
Date: Sun, 18 Sep 2022 03:06:55 +0000
Message-ID: <191358.c1250181031@nixpkgs.nixlore.dev>
In-Reply-To: <191358@nixpkgs.nixlore.dev>
References: <191358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191358#issuecomment-1250181031
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've faced the same problem few months ago, this adjustments resolved it for me:
```
systemd.services.github-runner = {
     serviceConfig = {
       ProtectProc = lib.mkForce "default";
       ProcSubset = lib.mkForce null;
       User = "ghrunner";
     };
   };
```
