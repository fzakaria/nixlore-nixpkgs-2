From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:20:30 +0000
Message-ID: <146515.rc754677768@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754677768
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default_path.patch b/pkgs/tools/system/incron/default_path.patch
> @@ -12,15 +12,17 @@ index 11fd04b..a8681bd 100644
> [...]
>  +    // try to recreate the user path as best as possible
>  +    std::string DEFAULT_PATH;
>  +    DEFAULT_PATH += "/run/wrappers/bin:";
>  +    DEFAULT_PATH += pwd->pw_dir;
> -+    DEFAULT_PATH += "/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/";
> ++    DEFAULT_PATH += "/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/:";
> ++    DEFAULT_PATH += pwd->pw_dir;
> ++    DEFAULT_PATH += "/.local/share/nix/bin:";

```suggestion
+    DEFAULT_PATH += "/.local/state/nix/bin:";
```
