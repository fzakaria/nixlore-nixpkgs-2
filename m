From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskserver: Enable cfg.group to read clients' certificates
Date: Tue, 06 Jun 2023 16:12:19 +0000
Message-ID: <235847.rc1219934973@nixpkgs.nixlore.dev>
In-Reply-To: <235847.rc1217128174@nixpkgs.nixlore.dev>
References: <235847@nixpkgs.nixlore.dev> <235847.rc1217128174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235847#discussion_r1219934973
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

> Does that imply that setting the `umask` doesn't work here (eg. `certtool` ignores it)?

Pretty much yes. `certtool` ensures by itself that only the user running `certtool` will have read and write access to the private keys that are generated. Hence the `chmod` for adding group read access to the private key is needed.
