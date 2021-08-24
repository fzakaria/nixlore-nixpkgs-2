From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.git: is not broken
Date: Tue, 24 Aug 2021 22:54:28 +0000
Message-ID: <96720.c905028898@nixpkgs.nixlore.dev>
In-Reply-To: <96720@nixpkgs.nixlore.dev>
References: <96720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96720#issuecomment-905028898
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git` is broken (again) since it doesn't work since the `MonadFail` proposal has been implemented:

```
Data/Git/Monad.hs:243:5: error:
    ‘fail’ is not a (visible) method of class ‘Monad’
    |
243 |     fail   = failGitM
    |     ^^^^

Data/Git/Monad.hs:316:5: error:
    ‘fail’ is not a (visible) method of class ‘Monad’
    |
316 |     fail   = failCommitAccessM
    |     ^^^^

Data/Git/Monad.hs:477:5: error:
    ‘fail’ is not a (visible) method of class ‘Monad’
    |
477 |     fail   = failCommitM
    |     ^^^^
```
