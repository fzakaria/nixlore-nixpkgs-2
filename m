From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: init at 0.7.1
Date: Fri, 21 Apr 2023 00:37:50 +0000
Message-ID: <226992.rc1173201393@nixpkgs.nixlore.dev>
In-Reply-To: <226992.rc1173182453@nixpkgs.nixlore.dev>
References: <226992@nixpkgs.nixlore.dev> <226992.rc1173182453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226992#discussion_r1173201393
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ukmm/default.nix b/pkgs/applications/emulators/ukmm/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +        "egui_dock-0.2.1" = "sha256-gGIO0boXKxLu0ABDH/uJhEZEoE/ql8E65LRmr0Xhv3s=";
> +        "junction-0.2.0" = "sha256-6+pPp5wG1NoIj16Z+OvO4Pvy0jnQibn/A9cTaHAEVq4=";
> +        "msbt-0.1.1" = "sha256-PtBs60xgYrwS7yPnRzXpExwYUD3azIaqObRnnJEL5dE=";
> +        "msyt-1.2.1" = "sha256-aw5whCoQBhO0u9Fx2rTO1sRuPdGnAAlmPWv5q8CbQcI=";
> +      };
> +  };
> +
> +  doCheck = false;

Oh, I think you can fix that with:

```nix
preCheck = ''
  export HOME=$TMDIR
'';
```
