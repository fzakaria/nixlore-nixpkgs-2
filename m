From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] haskellPackages: update stackage and hackage
Date: Mon, 20 Jun 2022 04:06:30 +0000
Message-ID: <178022.c1159944063@nixpkgs.nixlore.dev>
In-Reply-To: <178022@nixpkgs.nixlore.dev>
References: <178022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178022#issuecomment-1159944063
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann 

> The incorrect platforms meta attribute on hfsevents is a bug in hackage2nix which atm uses platform settings from PostProcess.hs

Can you explain this better?  I see `hfsevents` is now showing up in `Evaluation Errors` with a message like

```
in job ‘haskellPackages.hfsevents.x86_64-linux’:
error: Failed to evaluate apple-framework-Cocoa: «unsupported»: is not supported on ‘x86_64-linux’
```

It looks like `hfsevents` just no longer has the `platforms` settings it should?

You're saying this shouldn't block merging `haskell-updates`?  How would I know which of the current evalutation errors are due to things like this, verses actual evaluation errors that need to be fixed?
