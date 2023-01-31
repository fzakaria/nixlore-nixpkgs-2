From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using pkgs.fetchgit with an SSH URL: "error: cannot run ssh: No such file or directory"
Date: Tue, 31 Jan 2023 13:53:38 +0000
Message-ID: <195117.c1410398050@nixpkgs.nixlore.dev>
In-Reply-To: <195117@nixpkgs.nixlore.dev>
References: <195117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195117#issuecomment-1410398050
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW GitHub and GitLab require SSH public key to be associated with an account, yikes. I’d assume that other Git hosts have the same behavior, so that’s likely the reason why clone over SSH is not supported out-of-the-box.

As a workaround, it’s possible to instruct Git to rewrite SSH clone URLs to HTTPS.

```nix
(fetchFromGitHub {
  owner = "…";
  repo = "…";
  rev = "…";
  hash = "…";
  fetchSubmodules = true;
}).overrideAttrs (oldAttrs: {
  env = oldAttrs.env or { } // {
    GIT_CONFIG_COUNT = 1;
    GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
    GIT_CONFIG_VALUE_0 = "git@github.com:";
  };
})
```

cc @gou4shi1 as you’ve also stumbled on this issue recently 🥲

Edit: as mentioned below, this workaround is for Git repositories with submodules that use SSH instead of HTTPS on GitHub/GitLab. It will not work for private repositories.
