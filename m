From: "mm--" <mm--@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone broken by upgrading soci; it builds but doesn't launch a GUI
Date: Thu, 04 Nov 2021 19:23:24 +0000
Message-ID: <144577.c961348294@nixpkgs.nixlore.dev>
In-Reply-To: <144577@nixpkgs.nixlore.dev>
References: <144577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144577#issuecomment-961348294
X-GitHub-Login: mm--
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a screen recording to make things clearer.

In the meantime, I'm working around this using the following overlay:
```nix
self: super:
{
  soci = super.soci.overrideAttrs (old: rec {
    pname = "soci";
    version = "4.0.1";

    src = super.fetchFromGitHub {
      owner = "SOCI";
      repo = pname;
      rev = version;
      sha256 = "sha256-d4GtxDaB+yGfyCnbvnLRUYcrPSMkUF7Opu6+SZd8opM=";
    };
  });
}
```
This works well enough for me, but I don't have other packages (like Rstudio) that might require later versions of soci.
