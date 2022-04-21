From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testVersion: move from trivial-builders.nix
Date: Thu, 21 Apr 2022 00:11:18 +0000
Message-ID: <169449.rc854664769@nixpkgs.nixlore.dev>
In-Reply-To: <169449.patch.250ef1ff392b@nixpkgs.nixlore.dev>
References: <169449@nixpkgs.nixlore.dev> <169449.patch.250ef1ff392b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169449#discussion_r854664769
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1253,6 +1253,7 @@ mapAliases ({
>    terraform_1_0 = throw "terraform_1_0 has been renamed to terraform_1"; # Added 2021-12-08
>    terraform_1_0_0 = throw "terraform_1_0_0 has been renamed to terraform_1"; # Added 2021-06-15
>    tesseract_4 = throw "'tesseract_4' has been renamed to/replaced by 'tesseract4'"; # Converted to throw 2022-02-22
> +  testVersion = throw "'testVersion' has been moved to 'testers.testVersion'"; # Added 2022-04-20

Let's make this a proper alias, so that out-of-tree expressions can use the old location until all nixpkgs versions without the new location are end of life.

I've set up a little bit of code and process to support this. `lib.isInOldestRelease 2205` will evaluate to `true` when the time to start the migration comes. https://github.com/NixOS/release-wiki/pull/32 It's a new thing, so might need some clarification and some helper functions and whatnot.
