From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strange completion location breaks oh-my-zsh plugin
Date: Wed, 17 Nov 2021 17:10:46 +0000
Message-ID: <146393.c971783365@nixpkgs.nixlore.dev>
In-Reply-To: <146393@nixpkgs.nixlore.dev>
References: <146393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146393#issuecomment-971783365
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream does not have the necessary `#compdef gcloud` in the completion script so zsh does not load it automatically from the dirs listed in $FPATH

Add this to your packages and test gcloud and gsutils completions
```
(google-cloud-sdk.overrideAttrs (oldAttrs: {
  postInstall = ''
    sed -i '1 i #compdef gcloud' $out/share/zsh/site-functions/_gcloud
  '';
}))
```
