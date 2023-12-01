From: "lasseheia" <lasseheia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-cli writes absoloute executable store path to gitconfig
Date: Fri, 01 Dec 2023 18:43:44 +0000
Message-ID: <169115.c1836605059@nixpkgs.nixlore.dev>
In-Reply-To: <169115@nixpkgs.nixlore.dev>
References: <169115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169115#issuecomment-1836605059
X-GitHub-Login: lasseheia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for anyone interested:
```
programs.gh.gitCredentialHelper.enable = false;
programs.git.extraConfig.credential = {
  "https://github.com" = {
    helper = "!gh auth git-credential";
  };
  "https://gist.github.com" = {
    helper = "!gh auth git-credential";
  };
};
  ```
