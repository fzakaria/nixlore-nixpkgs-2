From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giph: Init at 1.1.1
Date: Mon, 29 Mar 2021 23:06:15 +0000
Message-ID: <117960.rc603669664@nixpkgs.nixlore.dev>
In-Reply-To: <117960.patch.72597be75156@nixpkgs.nixlore.dev>
References: <117960@nixpkgs.nixlore.dev> <117960.patch.72597be75156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117960#discussion_r603669664
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/giph/default.nix b/pkgs/applications/video/giph/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace src/giph \
> +      --replace '=(ffmpeg' '=(${ffmpeg}/bin/ffmpeg' \
> +      --replace '="$(xdotool' '="$(${xdotool}/bin/xdotool' \
> +  '' + lib.optionalString withSlop ''
> +      --replace '=(ffmpeg' '=(${ffmpeg}/bin/ffmpeg' \

this line doesn't look correct, why does it replace ffmpeg when `withSlop` is checked?
