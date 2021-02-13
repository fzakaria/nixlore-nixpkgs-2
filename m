From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Sat, 13 Feb 2021 00:00:56 +0000
Message-ID: <93327.c778520133@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-778520133
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acolinisi, so something like this?


### Bob's repo of Bob's Lang

// packageInfo.json (or a `.nix` equivlent)
```jsonc
"package": {
    "uuid": "bob1234", 
    "name": "bob_lang",
    "hostUrl": "http://github/bob1234/bobs_lang/master", // for issues
    "defaultVersion": "1.0.1-stable",
    "versions": {
        "1.0.1-beta": { /* package info (hash/url/dependences) */ },
        "1.0.1-stable": { /* package info (hash/url/dependences) */ },
        "1.0.0-stable": { /* package info (hash/url/dependences) */ },
        "0.7.1-stable": { /* package info (hash/url/dependences) */ },
    },
}
```

Then in the console/terminal
```
$ nix publish "$BOBS_REPO_PATH"
>  error no auth information, can't confirm you're allowed to use "uuid": "bob1234", 

# adds auth information from nix-discourse into a .config
$ nix publish "$BOBS_REPO_PATH"
> Thanks, other people will now be able to find your package when searching

$ nix seach bob_lang
> [searching database of 3rd party packages]
> found 
>     bob1234/bob_lang

$ nix seach bob_lang --verions
> [searching database of 3rd party packages]
> found 
>     bob1234/bob_lang  1.0.1-beta
>     bob1234/bob_lang  1.0.1-stable
>     bob1234/bob_lang  1.0.0-stable
>     bob1234/bob_lang  0.7.1-stable

$ nix install bob1234/bob_lang@1.0.1-beta
> getting the hashsum
> add the following to your shell.nix
>
>    bobs_lang = nixpkg.something { hashsum = "FN24...467K5"; gitFetch="git/exact/commit-hash"; }
>
```
