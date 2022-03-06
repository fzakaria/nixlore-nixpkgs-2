From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: systemd service hardening
Date: Sun, 06 Mar 2022 20:46:03 +0000
Message-ID: <163030.rc820284867@nixpkgs.nixlore.dev>
In-Reply-To: <163030.patch.334b30c464d9@nixpkgs.nixlore.dev>
References: <163030@nixpkgs.nixlore.dev> <163030.patch.334b30c464d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163030#discussion_r820284867
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -291,6 +291,17 @@ in
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
>          UMask = "0066";
> +        ProtectProc = "invisible";
> +        ProcSubset = "pid";
> +        SystemCallArchitectures = "native";

Actually running i686 binaries in a CI does seem common enough to allow it:

```suggestion
```
