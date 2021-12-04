From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: use yarn lockfile integrity field whenever possible
Date: Sat, 04 Dec 2021 06:18:59 +0000
Message-ID: <119522.rc762392191@nixpkgs.nixlore.dev>
In-Reply-To: <119522.patch.487aaa905f78@nixpkgs.nixlore.dev>
References: <119522@nixpkgs.nixlore.dev> <119522.patch.487aaa905f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119522#discussion_r762392191
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_yarn_lock.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_yarn_lock.js
> @@ -25,14 +25,16 @@ const result = []
>  
>  readFile
>    .on('line', line => {
> -    const arr = line.match(/^ {2}resolved "([^#]+)#([^"]+)"$/)
> +    const arr = line.match(/^ {2}resolved "([^#]+)([#][^"]+)*"$/)

Why wrap the hash in square brackets? And also use `*` instead of `?`.
