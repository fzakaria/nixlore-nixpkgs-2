From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] desktopToDarwinBundle: Patch Exec field codes
Date: Wed, 30 Mar 2022 02:57:00 +0000
Message-ID: <165112.rc838072412@nixpkgs.nixlore.dev>
In-Reply-To: <165112.rc833766015@nixpkgs.nixlore.dev>
References: <165112@nixpkgs.nixlore.dev> <165112.rc833766015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165112#discussion_r838072412
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -150,7 +150,16 @@ convertDesktopFile() {
> [...]
> +      local -r exec="$macOSExec"
> +    else
> +      local -r execRaw=$(getDesktopParam "${file}" "Exec")
> +      local -r exec="${execRaw// %[fFuUick]}"
> +      if [[ "$exec" != "$execRaw" ]]; then
> +        echo "desktopToDarwinBundle: Application bundles do not understand desktop entry field codes. Changed '$execRaw' to '$exec'."
> +      fi
> +    fi

If you `open Foo.app --args <args>`, the `<args>` will passed to the executable. I had to do that at work with the Microsoft Teams app to disable GPU rendering to save battery (before it got that in the app’s preferences). I also have a script that to open a file in Excel (handy for `.csv` files when you don’t want to open them in Numbers but don’t want to make Excel the default app).

However, like I said before, I’m not sure whether those matter or if translating them is the right thing to do on macOS. According to the spec, `%f` and `%u` are used when opening a file or URL. macOS doesn’t seem to care. When I hacked element-desktop to support for the `element:` URL scheme (to use GitHub to authenticate), I don’t think I bothered to change `%f` to `$1`, but I can’t remember. Seems worth revisiting once support for file associations and URL schemes is added.

Setting those aside, it’s the other three (`%i`, `%c`, and `%k`) I’m more concerned about. Those are static (referring back to information in the .desktop file or the .desktop file itself). My assumption is if an app specifies those in its .desktop file, it expects to get that information on the command-line. See my other comment re: apps that use these flags. There is one in nixpkgs I identified (though it is marked as broken on Darwin). I did a search of GitHub, and it seems to be used by Qt apps.
