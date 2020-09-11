From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.cfn-lint: fix importlib-resources version bounds
Date: Fri, 11 Sep 2020 20:25:12 +0000
Message-ID: <97762.c691296187@nixpkgs.nixlore.dev>
In-Reply-To: <97762@nixpkgs.nixlore.dev>
References: <97762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97762#issuecomment-691296187
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying this patch seemed to work (tested against GitHub source, not PyPi). Don't need to disable python2.7 then.
```
  postPatch = ''
    substituteInPlace setup.py --replace 'importlib_resources~=1.4;python_version<"3.7" and python_version!="3.4"' 'importlib_resources;python_version<"3.7"'
  '';
```
