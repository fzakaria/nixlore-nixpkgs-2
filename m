From: "jan-kouba" <jan-kouba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lens becomes unresponsive when trying to download logs.
Date: Thu, 23 Dec 2021 16:37:04 +0000
Message-ID: <123688.c1000414481@nixpkgs.nixlore.dev>
In-Reply-To: <123688@nixpkgs.nixlore.dev>
References: <123688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123688#issuecomment-1000414481
X-GitHub-Login: jan-kouba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still hitting this issue.
I'm still seeing exactly the same error message as described in the issue #135852, just with newer version.
It seems that Lens try to re-create extension directories on every start, but they create the extension directories without write permission. Then, on next start, when they try to delete files from the directories, it fails.

```
[node1:~/.config/Lens/extensions]$ ls -la
total 0
drwxr-xr-x 1 honza honza 240 23. pro 17.17 .
drwx------ 1 honza honza 992 23. pro 17.20 ..
dr-xr-xr-x 1 honza honza 128 23. pro 17.17 kube-object-event-status
dr-xr-xr-x 1 honza honza  50 23. pro 17.17 lenscloud-lens-extension
dr-xr-xr-x 1 honza honza 104 23. pro 17.17 license-menu-item
dr-xr-xr-x 1 honza honza 136 23. pro 17.17 metrics-cluster-feature
dr-xr-xr-x 1 honza honza 108 23. pro 17.17 node-menu
dr-xr-xr-x 1 honza honza 106 23. pro 17.17 pod-menu
dr-xr-xr-x 1 honza honza 102 23. pro 17.17 survey
dr-xr-xr-x 1 honza honza 108 23. pro 17.17 telemetry
```
