From: "timclassic" <timclassic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 27 Feb 2021 16:43:55 +0000
Message-ID: <113244.rc584155596@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r584155596
X-GitHub-Login: timclassic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,220 @@
> [...]
> +      # git.sr.ht's OAuth client ID and secret for meta.sr.ht
> +      # Register your client at meta.example.org/oauth
> +      "git.sr.ht".oauth-client-id = mkDefault null;
> +      "git.sr.ht".oauth-client-secret = mkDefault null;
> +      # Path to git repositories on disk
> +      "git.sr.ht".repos = mkDefault "/var/lib/git";
> +
> +      "git.sr.ht".outgoing-domain = mkDefault "http://git.sr.ht.local";

```suggestion
      "git.sr.ht".outgoing-domain = mkDefault "http://git.${cfg.originBase}";
```
