From: "bclaud" <bclaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam/fetchMixDeps: disable --only flag when mixEnv is empty
Date: Tue, 14 Feb 2023 00:46:42 +0000
Message-ID: <216214.r1296669606@nixpkgs.nixlore.dev>
In-Reply-To: <216214@nixpkgs.nixlore.dev>
References: <216214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216214#pullrequestreview-1296669606
X-GitHub-Login: bclaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested here with one Phoenix app and worked as intended.

Previously, to be able to fetch all deps, I had to override the installPhase with the following code
```sh
    installPhase = ''
      runHook preInstall
      mix deps.get
      find "$TEMPDIR/deps" -path '*/.git/*' -a ! -name HEAD -exec rm -rf {} +
      cp -r --no-preserve=mode,ownership,timestamps $TEMPDIR/deps $out
      runHook postInstall
      ''; 
```

Thank you very much!

Reviewed-by: bclaud <bclaud@users.noreply.github.com>
