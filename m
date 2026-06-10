From: "lunrox-luna" <lunrox-luna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Wed, 10 Jun 2026 08:04:19 +0000
Message-ID: <208951.c4667957859@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-4667957859
X-GitHub-Login: lunrox-luna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opencode seems also affected by this - have not created an issue yet but I can fix it by running codesign -f -s - [binary] in postBuild, which might be an avenue for some people to fix this while waiting for a fix.

Snippet looks like this - this was AI-generated as a note so please keep that in mind, it wont be perfect:

```
nativeBuildInputs =
            (previousAttrs.nativeBuildInputs or [])
            ++ prev.lib.optionals prev.stdenv.hostPlatform.isDarwin [
              prev.darwin.cctools
              prev.darwin.sigtool
            ];

        postBuild = (previousAttrs.postBuild or "") + prev.lib.optionalString
            prev.stdenv.hostPlatform.isDarwin
            ''
              echo "Re-signing opencode binary..."

              codesign -f -s - \
                dist/opencode-darwin-arm64/bin/opencode
            '';
      });
```
