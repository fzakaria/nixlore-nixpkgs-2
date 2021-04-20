From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-nvim hardcode nodejs path
Date: Tue, 20 Apr 2021 20:53:43 +0000
Message-ID: <91447.r640412596@nixpkgs.nixlore.dev>
In-Reply-To: <91447@nixpkgs.nixlore.dev>
References: <91447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91447#pullrequestreview-640412596
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should probably change the patch to be just
```
  postPatch  = ''
    substituteInPlace autoload/coc/util.vim \
      --replace "'' ? 'node'" "'' ? '${nodejs}/bin/node'"
  '''

just to avoid the inflexibility that patches have to minor changes.

Otherwise LGTM
