From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Tue, 29 Jun 2021 10:16:36 +0000
Message-ID: <128503.rc660478500@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660005729@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660005729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r660478500
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -61,13 +63,41 @@ makeWrapper() {
> [...]
> +                    {
> +                        # This abomination removes all occurences of the value that is to be prepended/appended.
> +                        # We add (or re-add) the value later. This ensures it's always the last or first value.
> +                        # As an example, adding /bin to a colon-separated environment variable would remove:
> +                        # - /bin:*
> +                        # - *:/bin:*
> +                        # - *:/bin
> +                        echo "OLDIFS=\$IFS"

I've added a commit that switches to using a heredoc. I'm pretty neutral to whether it's better or not, though. Less clutter, but worse indentation. However, if we don't care about how the resulting file looks at all, we could just indent the code in the heredoc.
