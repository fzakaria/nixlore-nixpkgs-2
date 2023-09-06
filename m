From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Wed, 06 Sep 2023 16:01:22 +0000
Message-ID: <251706.rc1317514333@nixpkgs.nixlore.dev>
In-Reply-To: <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev> <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#discussion_r1317514333
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +    "--compilation_mode"
> +    "opt"
> +  ];
> +
> +  bazelTargets = [
> +    "server:mozc_server"
> +    "gui/tool:mozc_tool"
> +  ];

```suggestion
  bazelTargets = [
    "server:mozc_server"
    "gui/tool:mozc_tool"
    "unix/emacs:mozc_emacs_helper"
  ];
```

Add `mozc_emacs_helper` to build targets.
