From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:21:29 +0000
Message-ID: <146515.rc754678279@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754678279
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swayr/icon-paths.patch b/pkgs/tools/wayland/swayr/icon-paths.patch
> @@ -1,8 +1,16 @@
> [...]
>  --- a/src/config.rs
>  +++ b/src/config.rs
> -@@ -197,6 +197,12 @@ impl Default for Format {
> +@@ -195,6 +195,7 @@ impl Default for Menu {
> +
> + impl Default for Format {
> +     fn default() -> Self {
> ++        let data_home = std::env::var("XDG_DATA_HOME").unwrap_or("~/.local/share".to_string());

```suggestion
+        let data_home = std::env::var("XDG_STATE_HOME").unwrap_or("~/.local/state".to_string());
```
