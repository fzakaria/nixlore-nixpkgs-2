From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov: init at 0.13.0
Date: Wed, 04 Jan 2023 19:18:40 +0000
Message-ID: <209034.c1371322151@nixpkgs.nixlore.dev>
In-Reply-To: <209034@nixpkgs.nixlore.dev>
References: <209034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209034#issuecomment-1371322151
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you need symlinkJoin. I think you need `makeWrapper` or `makeBinaryWrapper`.

If you add either of them into `nativeBuildInputs`, in your `postInstall` hook you will be able to use `makeWrapper`:

```
postInstall = ''
  makeWrapper $out/bin/ov $out/bin/ov-less --add-flags --config-file $out/share/$name/less.yaml
'';
```

Note that now  `less.yaml` is used by stuff in $out/bin, `less.yaml` must go into `$out/share/$name`, not `$out/share/doc`.
