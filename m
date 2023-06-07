From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskserver: Enable cfg.group to read clients' certificates
Date: Wed, 07 Jun 2023 15:36:43 +0000
Message-ID: <235847.rc1221810066@nixpkgs.nixlore.dev>
In-Reply-To: <235847.rc1217128174@nixpkgs.nixlore.dev>
References: <235847@nixpkgs.nixlore.dev> <235847.rc1217128174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235847#discussion_r1221810066
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskserver/helper-tool.py b/nixos/modules/services/misc/taskserver/helper-tool.py
> @@ -90,7 +94,7 @@ def certtool_cmd(*args, **kwargs):
>      """
>      return subprocess.check_output(
>          [CERTTOOL_COMMAND] + list(args),
> -        preexec_fn=lambda: os.umask(0o077),

TBH, I don't use taskserver myself as well anymore. I just tested the NixOS module for a brief period and it did work for me during that period. Since this PR doesn't change anything fundamental, I think it'd be safe enough to merge it. But it's your call. We can also ask for a review in one of the discourse threads [1](https://discourse.nixos.org/t/prs-in-distress/3604/60) or [2](https://discourse.nixos.org/t/prs-ready-for-review/3032/485).
