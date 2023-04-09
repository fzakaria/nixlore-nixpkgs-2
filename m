From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: handle invalid json in disable-breaking-updates
Date: Sun, 09 Apr 2023 20:00:01 +0000
Message-ID: <225357.rc1161334113@nixpkgs.nixlore.dev>
In-Reply-To: <225357.rc1161330091@nixpkgs.nixlore.dev>
References: <225357@nixpkgs.nixlore.dev> <225357.rc1161330091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225357#discussion_r1161334113
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/disable-breaking-updates.py b/pkgs/applications/networking/instant-messengers/discord/disable-breaking-updates.py
> @@ -25,7 +26,11 @@
>  
>  if os.path.exists(settings_path):
>      with settings_path.open(encoding="utf-8") as settings_file:
> -        settings = json.load(settings_file)
> +        try:
> +            settings = json.load(settings_file)
> +        except json.JSONDecodeError:
> +            print("[Nix] settings.json is malformed, letting Discord fix itself")

Oh I see, my mistake.  I assumed this was a wrapper script and that the `sys.exit(0)` meant it wouldn't proceed to launch discord itself.
