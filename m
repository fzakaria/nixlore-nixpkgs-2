From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Fri, 03 Dec 2021 12:09:25 +0000
Message-ID: <148257.rc761881986@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc761532993@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc761532993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r761881986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -15,7 +15,6 @@
>  , sendEmailSupport
>  , darwin
>  , nixosTests
> -, withLibsecret ? false
>  , pkg-config, glib, libsecret

@SuperSandro2000 and other people tend to clean up the `? null` since it is actually useless in Nixpkgs – the attribute will always be present even if you override it with `null` in an overlay. So a comment in the vein of `xxx can be passed null to disable feature yyy` might be cleaner.
