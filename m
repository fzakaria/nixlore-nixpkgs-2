From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: ignore global and user git config
Date: Thu, 05 Oct 2023 12:36:46 +0000
Message-ID: <256628.c1748813416@nixpkgs.nixlore.dev>
In-Reply-To: <256628@nixpkgs.nixlore.dev>
References: <256628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256628#issuecomment-1748813416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My proposed terrible fix would look like the following:

```diff
diff --git pkgs/build-support/fetchgit/nix-prefetch-git pkgs/build-support/fetchgit/nix-prefetch-git
index 1194b39dafd7..8e3fe456e681 100755
--- pkgs/build-support/fetchgit/nix-prefetch-git
+++ pkgs/build-support/fetchgit/nix-prefetch-git
@@ -417,6 +417,7 @@ fi
 tmpHomePath="$(mktemp -d "${TMPDIR:-/tmp}/nix-prefetch-git-tmp-home-XXXXXXXXXX")"
 exit_handlers+=(remove_tmpHomePath)
 HOME="$tmpHomePath"
+ln -s /build/.netrc "$HOME/"
 unset XDG_CONFIG_HOME
 export GIT_CONFIG_NOSYSTEM=1
```

if anyone has a better idea please let me know ❤️ 

Edit: #259177
