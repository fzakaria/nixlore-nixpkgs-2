From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/workflows/update-terraform-providers.yml: re-enable
Date: Fri, 07 Oct 2022 09:41:10 +0000
Message-ID: <194825.c1271362405@nixpkgs.nixlore.dev>
In-Reply-To: <194825@nixpkgs.nixlore.dev>
References: <194825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194825#issuecomment-1271362405
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there isn't a nice way of avoiding the prompt.

https://github.com/ryantm/nixpkgs-update/blob/ec0092589a8cf9ac040a1420696c93d0a2bb063f/src/Nix.hs#L355
```
    TP.setStdin (TP.byteStringInput "\n") $
    proc "timeout" [T.unpack timeout, "nix-shell", "maintainers/scripts/update.nix", "--argstr", "package", T.unpack attrPath ]
```

https://github.com/NixOS/nixpkgs/pull/194907
