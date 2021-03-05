From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ferdi half working
Date: Fri, 05 Mar 2021 23:43:10 +0000
Message-ID: <102969.c791793087@nixpkgs.nixlore.dev>
In-Reply-To: <102969@nixpkgs.nixlore.dev>
References: <102969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102969#issuecomment-791793087
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did some quick tests after a heads up from @juanluisbaptiste in  getferdi/sponsors-only#924 and apparently my problems were solved.

While not updated on nixpkgs:

```
    overlays = [
      (self: super: {
        ferdi = super.ferdi.overrideAttrs (old: rec {
          version = "5.6.0-beta.5";
          name = "${old.pname}-${version}";
          src = super.fetchurl {
            url =
              "https://github.com/getferdi/ferdi/releases/download/v${version}/ferdi_${version}_amd64.deb";
#              "https://github.com/getferdi/ferdi/releases/download/v5.6.0-beta.5/ferdi_5.6.0-beta.5_amd64.deb"
            sha256 = "sha256-fDUzYir53OQ3O4o9eG70sGD+FJ0/4SDNsTfh97WFRnQ=";
          };
        });
      })
    ];
  };
```

I still need to test the notification badges, but it's for another issue.

Furthermore, as no one has reported any more problems, I am closing this issue. If necessary, feel free to ping me or reopen the issue.
