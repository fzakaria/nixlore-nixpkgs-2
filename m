From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to update modified time on files in docker image
Date: Wed, 19 Oct 2022 22:38:53 +0000
Message-ID: <196804.c1284644398@nixpkgs.nixlore.dev>
In-Reply-To: <196804@nixpkgs.nixlore.dev>
References: <196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196804#issuecomment-1284644398
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth It looks like `tar` will override any modification time to `$SOURCE_DATE_EPOCH`:

```
              tar \
                --sort name \
                --numeric-owner --mtime "@$SOURCE_DATE_EPOCH" \
                --hard-dereference \
                -cf $out/layer.tar .
```

(https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L902)

So in `fakeRootCommands` I could change `SOURCE_DATE_EPOCH` to get the effect I want?
