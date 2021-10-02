From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix escape on updateScript of fluxcd, k3s, linode-cli
Date: Sat, 02 Oct 2021 23:39:32 +0000
Message-ID: <140300.r769533002@nixpkgs.nixlore.dev>
In-Reply-To: <140300@nixpkgs.nixlore.dev>
References: <140300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140300#pullrequestreview-769533002
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think arguably using a bash substitution is more readable, i.e.:

```diff 
-   sed -i "s/$1 = \".*\"/$1 = \"$2\"/" ./default.nix
+   sed -i "s/$1 = \".*\"/$1 = \"${2//\//\\\/}\"/" ./default.nix
```

But I think rather than escaping, we can change the character we use for sed to one that won't require escaping, so I think my actual suggestion is:

```diff
-   sed -i "s/$1 = \".*\"/$1 = \"$2\"/" ./default.nix
+   sed -i "s|$1 = \".*\"|$1 = \"$2\"|" ./default.nix
```

I think this will work because the SRI/base64 style hashes can have `/`, but can't have `|` characters.

An alternative idea might be to not use sed to edit the nix expression, but instead generate something like `version-metadata.json` using `jq`, and import that from the nix expression in order to get the version, sha256sum, etc. Generating a json file rather than `sed`-ing the nix expression seems like it might make the code for updating that file easier, though I guess with bash alone it makes less of a difference.

Realistically, I think changing this over to use `|` chars to delineate the parts of the sed expression is the easiest option, and I think it works / resolves the issue you ran into with `/` in shasums.
