From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Mon, 22 Feb 2021 07:28:02 +0000
Message-ID: <113932.rc580031021@nixpkgs.nixlore.dev>
In-Reply-To: <113932.rc579858222@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev> <113932.rc579858222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#discussion_r580031021
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -179,13 +179,8 @@ let
> [...]
> -             "$out/share/fish/functions/type.fish"
>        sed -e "s|\|cut|\|${coreutils}/bin/cut|"             \
>            -i "$out/share/fish/functions/fish_prompt.fish"
> -      sed -e "s|gettext |${gettext}/bin/gettext |"         \
> -          -e "s|which |${which}/bin/which |"               \
> -          -i "$out/share/fish/functions/_.fish"
>        sed -e "s|uname|${coreutils}/bin/uname|"             \
>            -i "$out/share/fish/functions/__fish_pwd.fish"   \

> (Note that -- from what I understand -- propagatedBuildInputs does not affect the runtime PATH of any binary; it's only for packages that include fish as a buildInput.)

Yes, you're right – my bad. So, the answer to your question, @krobelus, is that those binaries are _not necesarily_ in `PATH`. It is, however, not unlikely that we forgot to patch some commands. Probably just nobody noticed as users mostly have packages like `coreutils` in their `PATH`. 

I just noted that we don't run the tests. I guess, we should change that unless there's a specific reason that we don't.
