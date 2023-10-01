From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 09:03:40 +0000
Message-ID: <255688.rc1342103423@nixpkgs.nixlore.dev>
In-Reply-To: <255688.patch.70f36277f975@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.patch.70f36277f975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1342103423
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yunfaavatar/package.nix b/pkgs/by-name/yu/yunfaavatar/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "SYSCONFDIR=${placeholder "out"}/etc"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Utility for automatic centralized changing of avatar in Github, Discord, Steam, Hypixel, etc.";

Descriptions can't end in a `.`, I know this is an edge case, but to make your life easier you could just rewrite it like this e.g.:
```suggestion
    description = "Utility for automatic centralized changing of avatar in Github, Discord, Steam, Hypixel, and many more";
```
