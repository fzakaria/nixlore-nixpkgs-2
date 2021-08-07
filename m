From: "cmars" <cmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix kubebuilder
Date: Sat, 07 Aug 2021 16:06:48 +0000
Message-ID: <132903.r724830001@nixpkgs.nixlore.dev>
In-Reply-To: <132903@nixpkgs.nixlore.dev>
References: <132903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132903#pullrequestreview-724830001
X-GitHub-Login: cmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this and LGTM!

QA'd this locally and it seems to work fine. Was able to run `init` and `create-api`.

I noticed that `create-api` complained about not being able to execute `make` (even with `nix-shell -p gnumake`). This also might be a pre-existing condition, not sure.

```
2021/08/07 11:00:56 failed to create API: unable to run post-scaffold tasks of "base.go.kubebuilder.io/v3": exec: "make": executable file not found in $PATH
```

Of course, you can always run `make` yourself to workaround this.

Reviewed-by: cmars <cmars@users.noreply.github.com>
