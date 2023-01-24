From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: khal won't build on master because of failing tests
Date: Tue, 24 Jan 2023 17:18:29 +0000
Message-ID: <205014.c1402305037@nixpkgs.nixlore.dev>
In-Reply-To: <205014@nixpkgs.nixlore.dev>
References: <205014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205014#issuecomment-1402305037
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is extra annoying because you can't override it with an overlay.

```
final: prev: {
   khal = prev.khal.overrideDerivation (old: { doCheck = false; });
}
```

because the Python packages use `rec`.
