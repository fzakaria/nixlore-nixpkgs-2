From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet doesn't unlock on SDDM
Date: Sun, 01 Oct 2023 18:47:15 +0000
Message-ID: <258296.c1742165890@nixpkgs.nixlore.dev>
In-Reply-To: <258296@nixpkgs.nixlore.dev>
References: <258296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258296#issuecomment-1742165890
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this happens because the `sddm` module hardcodes PAM text that points to the `login` rules. Can you try this workaround?

```nix
{
  security.pam.services.login.enableKwallet = true;
}
```

The proper fix is to refactor `security.pam` so that desktop managers don't need to hardcode PAM rule files. You can help by [reviewing this PR](https://www.github.com/NixOS/nixpkgs/pull/255547).
