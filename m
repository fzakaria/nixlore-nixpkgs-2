From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: do not install distributed zsh completion
Date: Thu, 17 Dec 2020 22:25:59 +0000
Message-ID: <98010.c747738900@nixpkgs.nixlore.dev>
In-Reply-To: <98010@nixpkgs.nixlore.dev>
References: <98010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98010#issuecomment-747738900
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this should do the trick.

Create an overlay file in `~/.config/nixpkgs/overlays/git-zsh-completion.nix` with the following content, to create a new package that depends on `git` and installs the Zsh completion file. The code is based on #79578, but adapted to the proper paths (copy the completion file from `git` output into `git-zsh-completion` output).
``` nix
self: super:
{
  git-zsh-completion = super.stdenvNoCC.mkDerivation {
    pname = "git-zsh-completion";
    version = super.git.version;

    phases = [ "installPhase" ];

    installPhase = ''
      mkdir -p $out/share/zsh/site-functions
      cp ${super.git}/share/git/contrib/completion/git-completion.zsh $out/share/zsh/site-functions/_git

      # Patch the zsh completion script so it can find the Bash completion script.
      sed -i -e "/locations=(/a \${"\t\t"}'${super.git}/share/git/contrib/completion/git-completion.bash'" \
        $out/share/zsh/site-functions/_git
    '';
  };
}
```
Then install normally:
``` shell
$ nix-env -f <nixpkgs> -iA git git-zsh-completion
```
