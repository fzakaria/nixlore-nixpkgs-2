From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cq-editor aborts when started
Date: Tue, 28 Jul 2020 11:44:40 +0000
Message-ID: <93956.c664992356@nixpkgs.nixlore.dev>
In-Reply-To: <93956@nixpkgs.nixlore.dev>
References: <93956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93956#issuecomment-664992356
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcus Thank you for your quick response. I did some investigating.

It seems cq-editor is not properly wrapped. If I add `qt512.full` in the shell I can succesfully run cq-editor:

```
λ nix-shell -p qt512.full cq-editor

[nix-shell:~]$ CQ-editor
Namespace(filename=None)
/nix/store/gxmlv3cza16rwmk4q87nplpf0yb13v7f-python3.7-cadquery-2.0/lib/python3.7/site-packages/cadquery/utils.py:21: FutureWarning: Default walue of centerOption will change in next relase to ProjectedOrigin
  FutureWarning,
Layer manager created
Layer dimensions: 1824, 1397

[nix-shell:~]$
```

I think `wrapQtAppsHook` should be included in the `nativeBuildInputs`. See https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt.
 
I have tried adding `nativeBuildInputs = [ wrapQtAppsHook ];` to the derivation without success. The debug plugins output is the following [log.txt](https://github.com/NixOS/nixpkgs/files/4988133/log.txt) for me.
