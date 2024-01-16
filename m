From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Tue, 16 Jan 2024 11:47:44 +0000
Message-ID: <255086.rc1453316579@nixpkgs.nixlore.dev>
In-Reply-To: <255086.patch.2efad5a9dfb3@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.patch.2efad5a9dfb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1453316579
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -18,6 +18,23 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> +  ```
> +  To disable a package that was added elsewhere, you could do something like
> +  ```
> +  environment.systemPackages.foo.enable = false;
> +  ```
> +  (adding `lib.mkForce` to the assignment might be required, depending on the priority with which the attribute was previously assigned to).
> +  Note that packages that are added through the legacy list syntax, cannot reliably be disabled or overridden.
> +

> I checked several of the rebuilds and they are due to the ordering of the paths in the resulting list. This was in definition order before, and is in alphabetical order now, due to attrsets being sorted.

I believe this is important enough to be added to the release note.
While the definition order is sufficiently "unpredictable" that it should not be relied upon, that doesn't exclude the possibility that some configurations happen to rely on it by accident.
Could you add an item to describe this breaking aspect, in the Backward Incompatibilities section below?
