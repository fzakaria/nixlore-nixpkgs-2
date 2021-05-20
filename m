From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Thu, 20 May 2021 18:55:31 +0000
Message-ID: <123535.rc636388306@nixpkgs.nixlore.dev>
In-Reply-To: <123535.rc635414932@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.rc635414932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r636388306
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -300,6 +300,9 @@ rec {
>     *     |       `-- stack.fish -> /nix/store/6lzdpxshx78281vy056lbk553ijsdr44-stack-2.1.3.1/share/fish/vendor_completions.d/stack.fish
>     * ...
>     *
> +   * # creates multiple outputs, each the result of combining the corresponding outputs of the paths

Ah, yes, now I see what you mean. I've updated the comment to reflect this.

I would guess that we want the main outputs to be combined like this almost always, but if there are times where it's inappropriate, we would need a parameter to change the behavior. Do you see a use-case where we need the outputs to correspond exactly?
