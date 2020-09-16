From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Wed, 16 Sep 2020 07:13:27 +0000
Message-ID: <98014.c693220483@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#issuecomment-693220483
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking the simplest patching approach would be to add an environment variable to the wrapper with a serialized mapping of `{nix-store-path -> extension-name}` and then patch in to `GenerateIdForPath`:

*python/pseudocode:*
```py
nixmap = json.loads(os.getenv('NIX_CHROMIUM_EXTENSIONS`, ''))
path = nixmap.get(path, path)
```
