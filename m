From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.makeOverridable: Inject nonOverriddenArgs
Date: Tue, 07 Dec 2021 20:24:49 +0000
Message-ID: <148355.c988239892@nixpkgs.nixlore.dev>
In-Reply-To: <148355@nixpkgs.nixlore.dev>
References: <148355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148355#issuecomment-988239892
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd think this is best left to the user/tool. Notably `lib.functionArgs *.override` also exposes more information, it could also be used to inform the user about dependency overrides.

However, after writing the above sentence, I realized that `lib.functionArgs` can't be easily used from the CLI. You'd have to do
```
$ nix-instantiate --eval -E 'with import ./. {}; lib.attrNames (lib.filterAttrs (name: value: value) (lib.functionArgs polybar.override))'
[ "alsaSupport" "githubSupport" "i3GapsSupport" "i3Support" "iwSupport" "mpdSupport" "nlSupport" "pulseSupport" ]
```

which is quite inconvenient, compared to this PR:
```
$ nix-instantiate --eval -A polybar.nonOverriddenArgs
[ "alsaSupport" "githubSupport" "i3GapsSupport" "i3Support" "iwSupport" "mpdSupport" "nlSupport" "pulseSupport" ]
```

Considering this, I feel like it would be useful enough to add it.

However, the implementation should be changed to do the `filterAttrs` instead, because currently it doesn't work as expected after an `.override`:
```
$ nix-instantiate --eval -E '((import ./. {}).polybar.override { i3Support = true; }).nonOverriddenArgs'
[ "alsaSupport" "githubSupport" "i3GapsSupport" "iwSupport" "mpdSupport" "nlSupport" "pulseSupport" ]
```

Note how `i3Support` isn't in the list anymore, even though it's still just as valid to use it for configuration.

Then I also think a name like `.configOverrides` is more appropriate than `.nonOverriddenArgs`
