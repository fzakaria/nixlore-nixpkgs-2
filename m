From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyjwt: revert approach to conditionally disable test in override; home-assistant: fix build
Date: Mon, 10 May 2021 15:10:33 +0000
Message-ID: <122461.c836818874@nixpkgs.nixlore.dev>
In-Reply-To: <122461@nixpkgs.nixlore.dev>
References: <122461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122461#issuecomment-836818874
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build home-assistant

```
    # Pinned due to API changes in pyjwt>=2.0
    (mkOverride "pyjwt" "1.7.1"
      "15hflax5qkw1v6nssk1r0wkj83jgghskcmn875m3wgvpzdvajncd")
```

```
  mkOverride = attrname: version: sha256:
    self: super: {
      ${attrname} = super.${attrname}.overridePythonAttrs (oldAttrs: {
        inherit version;
        src = oldAttrs.src.override {
          inherit version sha256;
        };
      });
    };
```

Not sure why the version condition doesn't apply.
