From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.fetchgit not deterministic when fetching submodules
Date: Fri, 08 Dec 2023 03:34:22 +0000
Message-ID: <100498.c1846499310@nixpkgs.nixlore.dev>
In-Reply-To: <100498@nixpkgs.nixlore.dev>
References: <100498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100498#issuecomment-1846499310
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is using `leaveDotGit` or `deepClone` to avoid the `Server does not allow request for unadvertised object` error, you can maintain determinism adding a `postFetch` that deletes the `.git` folder:

```
src = fetchgit {
  ...
  fetchSubmodules = true;
  leaveDotGit = true;
  postFetch = ''
    rm -rf $out/.git
  '';
}
```
