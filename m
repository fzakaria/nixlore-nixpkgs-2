From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Fri, 10 May 2024 23:21:52 +0000
Message-ID: <143820.rc1597295690@nixpkgs.nixlore.dev>
In-Reply-To: <143820.r2050973030@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.r2050973030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597295690
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp b/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp
> @@ -0,0 +1,463 @@
> [...]
> +            return 1;
> +        }
> +    }
> +
> +    if (!group.empty()) {
> +        if (auto gr = getgrnam(group.c_str()); gr) {
> +            jobserver_st.st_gid = gr->gr_gid;
> +        } else if (gid_t gid; sscanf(group.c_str(), "%u%c", &gid, (char*) &gid) == 1) {

i am deeply confused by this code; why is it reading an unsigned directly followed by a character *into the same variable*?
