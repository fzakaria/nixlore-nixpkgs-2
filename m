From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Wed, 13 Sep 2023 15:03:17 +0000
Message-ID: <248184.c1717815295@nixpkgs.nixlore.dev>
In-Reply-To: <248184@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#issuecomment-1717815295
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, does this PR handle git (vcs ?) dependencies as specified [here](https://github.com/LycheeOrg/Lychee/blob/6285da91a1e915e4d2b1ea886935bc0ff4032e4e/composer.json#L19) ?
> 
> If not may be it could be stated in the docs !
> 
> I'm trying to package the above software and the tooling introduced by this PR gives me this :
> 
> ```
> Failed to clone the git@github.com:LycheeOrg/phpstan-lychee.git repository, try running in interactive mode so that you can enter your GitHub credentials
> 
> In Filesystem.php line 255:
> 
>   /homeless-shelter/.cache/composer/vcs does not exist and could not be creat
>   ed.
> ```
> 
> (the full nix expression is here : https://github.com/sinavir/sinavir/blob/lychee/lychee-nix/lychee.nix)
> 
> Nevertheless, this PR seems amazing ! Thanks for your work !
> 
> (PS: I'm not very familiar with composer so it may be just me not understanding how things are working)

I tried locally and I get:

```
❯ composer i
No composer.lock file present. Updating dependencies to latest instead of installing from lock file. See https://getcomposer.org/install for more information.
Loading composer repositories with package information
GitHub API limit (60 calls/hr) is exhausted, could not fetch https://api.github.com/repos/LycheeOrg/php-exif/contents/composer.json?ref=c78ec611bea970d61cfbf721dc4b5abb33437901. Create a GitHub OAuth token to go over the API rate limit. You can also wait until 2023-09-13 16:02:22 for the rate limit to reset.

When working with _public_ GitHub repositories only, head to https://github.com/settings/tokens/new?scopes=&description=Composer+on+x13+2023-09-13+1502 to retrieve a token.
This token will have read-only permission for public information only.
When you need to access _private_ GitHub repositories as well, go to https://github.com/settings/tokens/new?scopes=repo&description=Composer+on+x13+2023-09-13+1502
Note that such tokens have broad read/write permissions on your behalf, even if not needed by Composer.
Tokens will be stored in plain text in "/home/pol/.config/composer/auth.json" for future use by Composer.
For additional information, check https://getcomposer.org/doc/articles/authentication-for-private-packages.md#github-oauth
Token (hidden):
```

The new builder should support this kind of repo, but I have the feeling that you reached the limit for accessing that repo, that's why you get the error. Maybe this is something we could improve at some point (I have no clue how yet).
