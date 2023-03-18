From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 23:38:34 +0000
Message-ID: <221862.rc1141210549@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1141059402@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1141059402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141210549
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +      # We need to extract the app.asar file
> +      asar extract $opt/resources/app.asar ./app
> +
> +      # Remove lines 114 to 116 (inclusive) and replace with ''${localePaths}
> +      sed -i '114,116d' ./app/node_modules/spell-check/lib/locale-checker.js
> +      echo 'sed -i "114i ${localePatchs}" ./app/node_modules/spell-check/lib/locale-checker.js'
> +      sed -i "114i ${localePatchs}" ./app/node_modules/spell-check/lib/locale-checker.js

The code roughly looks like this upstream:

```javascript
        // Add operating system specific paths to the search list.
        if (this.checkDefaultPaths) {
            if (env.isLinux()) {
                searchPaths.push('/usr/share/hunspell');
                searchPaths.push('/usr/share/myspell');
                searchPaths.push('/usr/share/myspell/dicts');
            }

            if (env.isDarwin()) {
                searchPaths.push('/');
                searchPaths.push('/System/Library/Spelling');
            }

            if (env.isWindows()) {
                searchPaths.push('C:\\');
            }
        }
```

The idea was to remove the pathes in the `if (env.isLinux()) {` block, and instead replace them with our own paths.

Is it necessary to remove those path ? It would enhance compatibility on non NixOS Linux systems, but it would reference something not managed by Nix.

If it's not necessary, I can just `sed "if (this.checkDefaultPaths) {"i ${localePatchs}`, to rely on the actual code instead of line numbers
