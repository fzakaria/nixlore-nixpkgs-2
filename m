From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pre-commit` can't find modules
Date: Sun, 18 Jun 2023 01:47:54 +0000
Message-ID: <238345.c1595921979@nixpkgs.nixlore.dev>
In-Reply-To: <238345@nixpkgs.nixlore.dev>
References: <238345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238345#issuecomment-1595921979
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to replicate this by using the flake.nix above and adding the following `.pre-commit-config.yaml`.

```yaml
repos:
    - repo: meta
      hooks:
        - id: check-hooks-apply
```

It was probably caused by this: https://github.com/NixOS/nixpkgs/pull/235123. I'm surprised because I thought that pre-commit did its magic in virtualenvs built for the job.  Perhaps this is not the case for the "meta" repo.  

I'd love it if there were a smart fix which both kept pre-commit from cluttering up the PYTHONPATH (that's what the above PR fixes) and *also* didn't break pre-commit in this way.  If such a fix doesn't show up soon, I won't complain about just reverting that PR.  It's probably now brokener than it was 😞 .
