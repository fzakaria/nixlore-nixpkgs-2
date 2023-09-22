From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 11:16:13 +0000
Message-ID: <256601.rc1334245627@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1334245627
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vpp/default.nix b/pkgs/servers/vpp/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +     # Replace hard-coded python with one that can be referenced from
> +     # the built environment
> +    substituteInPlace \
> +      tools/vppapigen/vppapigen \
> +      vpp-api/vapi/vapi_c_gen.py \
> +      vpp-api/vapi/vapi_cpp_gen.py \
> +      vpp-api/vapi/vapi_json_parser.py \
> +      --replace "#!/usr/bin/env python3" "#!$(command -v python)"

use patchShebangs instead
