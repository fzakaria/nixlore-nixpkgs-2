From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: unstable-2021-11-08 -> unstable-2021-11-13
Date: Wed, 17 Nov 2021 21:51:50 +0000
Message-ID: <145882.c972104021@nixpkgs.nixlore.dev>
In-Reply-To: <145882@nixpkgs.nixlore.dev>
References: <145882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145882#issuecomment-972104021
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't yet tested this PR, but I was able to get the latest version of Invidious working with the following override. It seems to work to set the `SSL_CERT_FILE` env var instead of patching BoringSSL.

```
invidious.overrideAttrs (old: {
      src = fetchFromGitHub {
        owner = "iv-org";
        repo = "invidious";
        rev = "be1a390b505487aa2a2c9f1790cb9a80b6ca7fae";
        sha256 = "0jzmd1rvax4f6ppxgw63qc5gnbdzc7ivwk0w8m1116ny62bjlb2s";
      };
      nativeBuildInputs = old.nativeBuildInputs ++ [ makeWrapper ];
      postInstall = ''
        ${old.postInstall}
        wrapProgram $out/bin/invidious \
          --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
      '';
    });
```
