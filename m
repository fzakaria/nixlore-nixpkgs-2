From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastpass-cli: Add gitcredentials helper and format
Date: Thu, 10 Jun 2021 12:12:06 +0000
Message-ID: <126472.c858567498@nixpkgs.nixlore.dev>
In-Reply-To: <126472@nixpkgs.nixlore.dev>
References: <126472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126472#issuecomment-858567498
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other route I could've taken is the switch:

```nix
{
...
, enableGitCredentials ? false
}:

stdenv.mkDerivation rec {
...
  postInstall = [
    ''
      install -Dm644 -T ../contrib/lpass_zsh_completion $out/share/zsh/site-functions/_lpass
      install -Dm644 -T ../contrib/completions-lpass.fish $out/share/fish/vendor_completions.d/lpass.fish
    ''
  ] ++ lib.optional enableGitCredentials ''
    install -Dm755 -T ../contrib/examples/git-credential-lastpass $out/bin/git-credential-lastpass
  '';
}
```
This will require override like this: `(lastpass-cli.override { enableGitCredentials = true; })`

Both work for me, but I think seamless UX is provided by original PR + it doesn't harm to have additional shell script IMHO 🙂
