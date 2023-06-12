From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: init at 1.22.0
Date: Mon, 12 Jun 2023 13:31:38 +0000
Message-ID: <236839.rc1226673214@nixpkgs.nixlore.dev>
In-Reply-To: <236839.rc1226547074@nixpkgs.nixlore.dev>
References: <236839@nixpkgs.nixlore.dev> <236839.rc1226547074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236839#discussion_r1226673214
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "deck";
> +  version = "1.22.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Kong";
> +    repo = "deck";
> +    rev = "v${version}";
> +    sha256 = "sha256-BCx4bw+FrnH291sp52Dz+dc6cYtoLAt8fmdF6YbmgOE=";

I was promoted to maintainer two weeks ago, after having submitted a couple of pull requests in `nixpkgs`. One recurring request I received was to change from `sha256` to `hash`.

Now that I'm a nixpkgs maintainer, I find myself making similar review requests and asking contributors to make the change.

However, I agree with you that there is no existing guideline for this. I'm concerned about the lack of documentation, so I've already inquired whether any written guidelines exist that we can provide to contributors. Unfortunately, there are none. During the holidays, I plan to initiate an effort to create such a guide.

Given this situation, I believe it's not appropriate for us as maintainers to demand changes to code that is functioning correctly.

So, if you prefer not to make this change, it's perfectly fine, and I won't be offended. However, if you decide to make the change, it would be greatly appreciated. Regardless of your decision, your pull request will be merged as is.

The main reason for this change is to accommodate potential future hashing algorithms and to adopt the hash + SRI format, which makes sense. I believe that over time, we will all gradually transition to this approach. Additionally, using `sha256 = "sha256-...";` is a bit redundant since it duplicates the `sha256` keyword.
