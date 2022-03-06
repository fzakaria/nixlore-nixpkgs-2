From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sun, 06 Mar 2022 02:06:36 +0000
Message-ID: <160972.rc820168735@nixpkgs.nixlore.dev>
In-Reply-To: <160972.rc820145308@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.rc820145308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r820168735
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -23,6 +24,7 @@ let
>         ${extraSessionCommands}
>         export _SWAY_WRAPPER_ALREADY_EXECUTED=1
>       fi
> +   '' + lib.optionalString dbusSupport ''

Okay, pushed.

I tried to write the conditional logic in the most maintainable way I could.  The doubly-nested antiquotation isn't pretty, but wrapping the entire `if`..`else`..`fi` block in `lib.optional` and then adding a completely separate code path seemed even worse.
