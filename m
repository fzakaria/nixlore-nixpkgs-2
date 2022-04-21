From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> unstable-2022-04-20
Date: Thu, 21 Apr 2022 17:40:49 +0000
Message-ID: <169347.c1105507295@nixpkgs.nixlore.dev>
In-Reply-To: <169347@nixpkgs.nixlore.dev>
References: <169347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169347#issuecomment-1105507295
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following error when running this from nixpkgs-review:
```console
[nix-shell:~/.cache/nixpkgs-review/pr-169347-1]$ ./results/nuclear/bin/nuclear
      main › (node:2) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `nuclear --trace-deprecation ...` to show where the warning was created)
[2:0421/193633.580170:FATAL:gpu_data_manager_impl_private.cc(415)] GPU process isn't usable. Goodbye.
```
Adding the `--no-sandbox` flags fixes it, although that's a bit annoying. According to https://github.com/LedgerHQ/ledger-live-desktop/issues/4253#issuecomment-926215043 this should be fixed with an upstream electron update, we might want to wrap the binary in the meantime.

Other than that, this looks good to me :+1:
