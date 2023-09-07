From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.@commitlint/config-conventional: add as package
Date: Thu, 07 Sep 2023 09:00:13 +0000
Message-ID: <253821.c1709764927@nixpkgs.nixlore.dev>
In-Reply-To: <253821@nixpkgs.nixlore.dev>
References: <253821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253821#issuecomment-1709764927
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, tried to install the package with:

```nix
{
  home.packages = with pkgs; [
    commitlint
    nodePackages."@commitlint/config-conventional"
    husky
  ];
}
```

And hook still did not work, I guess it wants config to be under the same directory as @commitlint/cli. So adding a global package might not solve anything, we need to add it as a dep I guess.
