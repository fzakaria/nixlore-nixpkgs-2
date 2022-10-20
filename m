From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya-vim: repo split & migrated
Date: Thu, 20 Oct 2022 02:02:29 +0000
Message-ID: <195927.c1284805176@nixpkgs.nixlore.dev>
In-Reply-To: <195927@nixpkgs.nixlore.dev>
References: <195927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195927#issuecomment-1284805176
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this waits in review, if anyone needs the copy/paste version for Vim plugin overrides:

```nix
{
  himalaya-vim = vimUtils.buildVimPluginFrom2Nix {
    pname = "himalaya-vim";
    version = "2022-10-09";
    src = fetchFromSourcehut {
      owner = "~soywod";
      repo = "himalaya-vim";
      rev = "747ff2a6055839cb5b403b540883515af37b7117";
      sha256 = "sha256-0WP9JoKN/A5bmnRjQJnquk3mRC7NEflUAdqki7+zqBU=";
    };
    dependencies = with pkgs; [ himalaya ];
  };
}
```

I don't want continue force pushing to try to keep the branch up to date.
