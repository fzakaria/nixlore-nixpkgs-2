From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vdirsyncer: deprecate vdirsyncerStable
Date: Mon, 09 Nov 2020 05:56:02 +0000
Message-ID: <103073.rc519567415@nixpkgs.nixlore.dev>
In-Reply-To: <103073.rc519478676@nixpkgs.nixlore.dev>
References: <103073@nixpkgs.nixlore.dev> <103073.rc519478676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103073#discussion_r519567415
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -643,6 +643,7 @@ mapAliases ({
>    v8_3_16_14 = throw "v8_3_16_14 was removed in 2019-11-01: no longer referenced by other packages";
>    valadoc = throw "valadoc was deprecated on 2019-10-10: valadoc was merged into vala 0.38";
>    vamp = { vampSDK = vamp-plugin-sdk; }; # added 2020-03-26
> +  vdirsyncerStable  = vdirsyncer; # added 2020-11-08, see https://github.com/NixOS/nixpkgs/issues/103026#issuecomment-723428168

sorry, ofborg does not like this, and will fail if something is written to stderr

```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-103073/nixpkgs -qaP --xml --out-path --show-trace --meta
trace: warning: vdirsyncerStable has been deprecated, please use vdirsyncer
4 packages updated:
khal python37Packages.vdirsyncer (2018-08-05 → 0.16.8) python38Packages.vdirsyncer (2018-08-05 → 0.16.8) vdirsyncer (2018-08-05 → 0.16.8)

2 packages removed:
python3.7-vdirsyncer (†0.16.8) python3.8-vdirsyncer (†0.16.8)
```
