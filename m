From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callHackageDirect suggests wrong hash in case of multiple revisions
Date: Tue, 24 Aug 2021 20:30:43 +0000
Message-ID: <134747.c904953277@nixpkgs.nixlore.dev>
In-Reply-To: <134747@nixpkgs.nixlore.dev>
References: <134747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134747#issuecomment-904953277
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revision don't cause a new tarball to be uploaded, so the hash is indeed correct (and stays correct). Instead revisions need to be handled separately because the only thing exposed by hackage are the updated cabal files (so it is limited what you can change in a revision).

That there's no convenient interface in `callHackageDirect` for revisions is unfortunate indeed and we should consider adding this. In the meantime the following workaround should work:

```nix
overrideCabal (callHackageDirect { pkg = "mypkg"; version = "1.2.0"; sha256 = "…"; }) {
  revision = "1";
  editedCabalFile = sha256;
}
```
