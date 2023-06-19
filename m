From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Mon, 19 Jun 2023 12:08:02 +0000
Message-ID: <235859.c1597069768@nixpkgs.nixlore.dev>
In-Reply-To: <235859@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#issuecomment-1597069768
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to work like this:
```
{
  emacs = final.emacs-pgtk.overrideAttrs (oldAttrs: {                                                     
    passthru = oldAttrs.passthru // {
      nativeComp = oldAttrs.passthru.withNativeCompilation or oldAttrs.passthru.nativeComp;
    };
  });
}
```

Perhaps the passthru of `nativeComp` should still remain for a transition period. Not sure how many other external tools relies on this attribute.
