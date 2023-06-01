From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-oauth: init at 0.7.0
Date: Thu, 01 Jun 2023 22:53:32 +0000
Message-ID: <235464.rc1213756338@nixpkgs.nixlore.dev>
In-Reply-To: <235464.patch.94923b5c843e@nixpkgs.nixlore.dev>
References: <235464@nixpkgs.nixlore.dev> <235464.patch.94923b5c843e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235464#discussion_r1213756338
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-oauth/default.nix b/pkgs/applications/version-management/git-credential-oauth/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Git credential helper that securely authenticates to GitHub, GitLab and BitBucket using OAuth";
> +    homepage = "https://github.com/hickford/git-credential-oauth";
> +    changelog = "https://github.com/hickford/git-credential-oauth/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.shyim ];
> +  };

`with lib;`'s scope is huge.
And there is `lib.version`.

The `version` in `meta.changelog` still refers to the right `version` (in the `rec` scope), don't get me wrong -- it works.
But there are some reviewers lately that suggest `src.rev` instead or dropping `with lib;` in `meta` altogether.
I am still not entirely sold on that, and there is no RFC or anything regarding this, so it's up to you.

E.g.
```suggestion
  meta = {
    description = "Git credential helper that securely authenticates to GitHub, GitLab and BitBucket using OAuth";
    homepage = "https://github.com/hickford/git-credential-oauth";
    changelog = "https://github.com/hickford/git-credential-oauth/releases/tag/${src.rev}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ shyim ];
  };
```
