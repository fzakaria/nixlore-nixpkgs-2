From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/versions: dateFormat init
Date: Sun, 30 Apr 2023 13:54:57 +0000
Message-ID: <228802.rc1181235673@nixpkgs.nixlore.dev>
In-Reply-To: <228802.patch.0a8854df74f1@nixpkgs.nixlore.dev>
References: <228802@nixpkgs.nixlore.dev> <228802.patch.0a8854df74f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228802#discussion_r1181235673
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/versions.nix b/lib/versions.nix
> @@ -61,4 +61,17 @@ rec {
> [...]
> +
> +     Example:
> +       dateFormat "19700101"
> +       => "1970-01-01"
> +       dateFormat self.lastModifiedDate # (20230426163528)
> +       => "2023-04-26"
> +  */
> +  dateFormat = d:

This name is way too generic for such specific functionality. I'd call it something like `fromFlakesLastModifiedToISO8601`, or even better, change Flakes so it exposes this directly instead of having to parse a string
