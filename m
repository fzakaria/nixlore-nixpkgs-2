From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Sun, 13 Dec 2020 17:01:39 +0000
Message-ID: <103121.c744036843@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-744036843
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am getting the same error and running the `systemd-tmpfiles --create` command does not fix the issue.
> 
> Here is a log. The root cause seems to be trying to read the `oom_kill field` error on the first line:

I can't see anything here that relates this particular failure directly to the acme module. My only assumption right now would be that something in systemd is failing to apply the `ProtectSystem=full` attribute in the service. Can you try putting this in your config and reporting back?:
```nix
systemd.services."example.org".serviceConfig.ProtectSystem = lib.mkForce false;
```
