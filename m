From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 12:56:54 +0000
Message-ID: <143820.rc1597444843@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1597295690@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1597295690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597444843
X-GitHub-Login: pennae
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

that's a "a uint with no whitespace and nothing following it", which cannot be easily done with strtol or other functions. the extra pointer and `%c` will have no effect if the input string contains no extra data and sscanf will return 1 (or 0), but it'll be matched and assigned if there is and sscanf will return 2.
