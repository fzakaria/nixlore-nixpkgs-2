From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: remove fallocate and use dd as the main swap creation method
Date: Sat, 13 Nov 2021 15:26:54 +0000
Message-ID: <145758.c968085629@nixpkgs.nixlore.dev>
In-Reply-To: <145758@nixpkgs.nixlore.dev>
References: <145758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145758#issuecomment-968085629
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the truncate was added in b30852ed41f7e6729de9a75a71a671ce7d03dff9
```
fallocate doesn't shrink files, use truncate for that. truncate can also
    be used to grow files, but it creates "holes" in the file which doesn't
    work with swapfiles.
 ```
 
 but dd does "shrink"(overwrite) files so its not required anymore
