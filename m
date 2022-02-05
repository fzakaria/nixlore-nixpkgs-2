From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: improve overridability; set plugin dir through the environment
Date: Sat, 05 Feb 2022 18:20:55 +0000
Message-ID: <158246.rc800085665@nixpkgs.nixlore.dev>
In-Reply-To: <158246.rc800083347@nixpkgs.nixlore.dev>
References: <158246@nixpkgs.nixlore.dev> <158246.rc800083347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158246#discussion_r800085665
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
> @@ -11,7 +11,7 @@ symlinkJoin {
>    in ''
>      makeWrapper ${zathura_core.bin}/bin/zathura $out/bin/zathura \
>        --prefix PATH ":" "${lib.makeBinPath [ file ]}" \
> -      --add-flags --plugins-dir="$out/lib/zathura"
> +      --set ZATHURA_PLUGINS_PATH "$out/lib/zathura"

:+1: for `--prefix`, regarding the change, to quote my commit message:

```


As soon as you open another window in zathura from zathura (e.g.
to follow a PDF-embedded link to another PDF), it currently fails
because --plugins-dir= isn't passed along. This is because zathura
uses argv[0][1] to open another process and the GApps-wrapper inside
zathuraPkgs.zathura_core does a exec -a "$0" which isn't the
bin/zathura from the wrapper that appends --plugins-dir=:

execve("/nix/var/nix/profiles/per-user/ma27/home-manager-140-link/home-path/bin/zathura", ["/nix/var/nix/profiles/per-user/ma27/home-manager-140-link/home-path/bin/zathura", "/home/ma27/Documents/Uni/Studium/Notepad/Aktuell/Index.pdf"], 0x7ffd7a4bf4b0 /* 108 vars */) = 0
execve("/nix/store/2wjhxbgzcnn0qqdwqy0m01hw39dxwfmk-zathura-0.4.8-bin/bin/zathura", ["/nix/store/2wjhxbgzcnn0qqdwqy0m01hw39dxwfmk-zathura-0.4.8-bin/bin/zathura", "--plugins-dir=/nix/store/wcch63yzwykc9x5393dzjfdxsf80mrb8-zathura-with-plugins-0.4.8/lib/zathura", "/home/ma27/Documents/Uni/Studium/Notepad/Aktuell/Index.pdf"], 0x1442010 /* 107 vars */) = 0
execve("/nix/store/2wjhxbgzcnn0qqdwqy0m01hw39dxwfmk-zathura-0.4.8-bin/bin/.zathura-wrapped", ["/nix/store/2wjhxbgzcnn0qqdwqy0m01hw39dxwfmk-zathura-0.4.8-bin/bin/zathura", "--plugins-dir=/nix/store/wcch63yzwykc9x5393dzjfdxsf80mrb8-zathura-with-plugins-0.4.8/lib/zathura", "/home/ma27/Documents/Uni/Studium/Notepad/Aktuell/Index.pdf"], 0x81d010 /* 108 vars */) = 0

I figured it's way simpler to actually use the environment variable
ZATHURA_PLUGINS_PATH for that purpose as the environment is
inherited when a new process is started.

```
