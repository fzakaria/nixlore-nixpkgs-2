From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agkozak-zsh-prompt: init at 3.11.1
Date: Sat, 05 Mar 2022 20:25:27 +0000
Message-ID: <162657.rc820144769@nixpkgs.nixlore.dev>
In-Reply-To: <162657.patch.0fb036a25fa7@nixpkgs.nixlore.dev>
References: <162657@nixpkgs.nixlore.dev> <162657.patch.0fb036a25fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162657#discussion_r820144769
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/agkozak-zsh-prompt/default.nix b/pkgs/shells/zsh/agkozak-zsh-prompt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    cp -r -- lib/ agkozak-zsh-prompt.plugin.zsh prompt_agkozak-zsh-prompt_setup "$plugindir"/
> +  '';
> +
> +  meta = with lib; {
> +    description = "A fast, asynchronous Zsh prompt";
> +    homepage = "https://github.com/agkozak/agkozak-zsh-prompt";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

Why only Unix? The project's readme even says

> This prompt has been tested on numerous Linux and BSD distributions, as well as on Solaris, and in Windows environments (MSYS2, Cygwin, and WSL). It should also work perfectly on MacOS.

Therefore I suggest:
```suggestion
    platforms = platforms.all;
```
