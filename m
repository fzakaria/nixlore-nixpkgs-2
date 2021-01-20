From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: update xcode versions
Date: Wed, 20 Jan 2021 18:09:23 +0000
Message-ID: <100687.c763833635@nixpkgs.nixlore.dev>
In-Reply-To: <100687@nixpkgs.nixlore.dev>
References: <100687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100687#issuecomment-763833635
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed. Let me know if there are any other issues

On Wed, Jan 20, 2021 at 08:40 Matthew Bauer <notifications@github.com>
wrote:

> *@matthewbauer* commented on this pull request.
> ------------------------------
>
> In pkgs/os-specific/darwin/xcode/default.nix
> <https://github.com/NixOS/nixpkgs/pull/100687#discussion_r561112762>:
>
> >
>  let requireXcode = version: sha256:
>    let
>      xip = "Xcode_" + version +  ".xip";
>      # TODO(alexfmpe): Find out how to validate the .xip signature in Linux
> -    unxip = if stdenv.isDarwin
> +    unxip = if targetPlatform.isDarwin
>
> this should be stdenv or buildPlatform ~ users will use these instructions
> on the machine their building things, not what they're targeting
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/100687#pullrequestreview-572418185>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAVRX5DPRZHFGJMZEUFJAC3S24BQ3ANCNFSM4SS5EBBQ>
> .
>
--
- Steven
