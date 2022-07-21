From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: fix systemd defaults for common workflows
Date: Thu, 21 Jul 2022 13:59:24 +0000
Message-ID: <181867.rc926711725@nixpkgs.nixlore.dev>
In-Reply-To: <181867.patch.c34749dd635b@nixpkgs.nixlore.dev>
References: <181867@nixpkgs.nixlore.dev> <181867.patch.c34749dd635b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181867#discussion_r926711725
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -300,20 +299,35 @@ in
> [...]
>          UMask = "0066";
>          ProtectProc = "invisible";
> -        ProcSubset = "pid";
>          SystemCallFilter = [
> -          "~@debug"
> -          "~@mount"
> -          "~@privileged"
> +          "~@capset"

Didn't catch that one in time but `capset` is also not a set but a system call:

```suggestion
          "~capset"
```
